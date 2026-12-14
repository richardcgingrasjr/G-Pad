partRender = "bottom"; //["knob", "top", "bottom", "button", "switch", "batterystrap", assembly]

// switch Dimensions
plateThickness = 3.0;
switchPlateThickness = 1.5;
switchDimension = 13.9; //going 0.1mm below spec seems to hold better in PLA
switchNominal = 14.0;
switchGap = 5.05;
keycapDimension = 19.05;

// Electronics
microController = "Framework"; //["Framework", "KB2040"]
encoderDia = 7.0;

// Framework Control Board
fwc_holeDia = 2.4;
fwc_holeSpacingX = 85.0;
fwc_holeSpacingY = 17.5;
fwc_buttonSpacingX = 7;
fwc_buttonSpacingY = 21;
fwc_usbSpacingX = 14.1;
fwc_usbSpacingY = 29.5;
fwc_usbSpacingZ = 6;
fwc_usbX = 9.3;
fwc_usbY = 3.5;
fwc_lightSpacingX = 16.2;
fwc_lightSpacingY = 21.1;
fwc_lightSpacingDiff = 5.0;
fwc_lightDia = 2.0;
fwc_lightQty = 4;
fwc_switchSpacingX = 34.0;
fwc_switchSpacingY = 29.5;
fwc_switchSpacingZ = 5;
fwc_switchX = 13.5;
fwc_switchY = 4;
fwc_switchTravel = 5.5;
fwc_switchSize = 1.6;
fwc_boardPlateClearance = 5.0;
fwc_insertDia = 3.3;
fwc_BoardClearance = 7.0;
fwc_buttonDia = 4.0;
fwc_buttonSpacing = 1.7;

// Main Body
bodyWidth = 150.0;
bodyDepth = 175.0;
bodyMainDepth = 125.0;
bodyTopAngle = 155.0;
bodyTopDepth = 50.0;
bodyThickness = 17.0;
bodyRadius = 1.5;
bodyFeetDia = 13.3;

// Battery Dimensions
batteryDepth = 44;
batteryWidth = 33;
batteryHeight = 10;
batteryHoleDia = 2.6;

// Knob Dimensions
knobOuterDia = 45.0;
knobInnerDia = 5.7;
knobThickness = 18.0;
knobRidgeDia = 1.5;
knobRidgeQty = 60;
knobRadius = 1.5;

// Hardware Dimensions
m2_5InsertDia = 3.4;
m2_5InsertDepth = 4.0;
m2_5Dia = 2.8;
m2InsertDia = 2.8;
m2Dia = 2.2;
m2HeadDia = 4.0;


/*[Render Settings]*/
// Preview Polly count
PreviewPolly = 50; //[10:1:100]
// Render Polly count
RenderPolly = 200; //[50:1:1000]
$fn = $preview ? PreviewPolly : RenderPolly;

// Recursive function to sum up elements up to but not including a given index
function sum_up_to_index(list, index) = (index <= 0) ? 0 : list[index - 1] + sum_up_to_index(list, index - 1);

module _text(text="test",FontSize=5, Alignment="center", FontStyle="Liberation Mono:style=Bold") {
    linear_extrude(1){
        text(text, size=FontSize, font=FontStyle, halign=Alignment);
    }
}

module _knob(){
    difference(){
        hull(){
            translate([0,0,knobThickness-knobRadius]) cylinder(d2=knobOuterDia-knobRadius,d1=knobOuterDia,h=knobRadius);
            translate([0,0,0]) cylinder(d1=knobOuterDia-knobRadius,d2=knobOuterDia,h=knobRadius);
        } // main body
        translate([0,0,-0.01]) cylinder(d=knobInnerDia,h=knobThickness*0.85); // big cut for shaft
        translate([0,0,-0.01]) cylinder(d=knobOuterDia/2,h=knobThickness*0.25); // clearance cut for nut on shaft
        for (i=[0:1:knobRidgeQty]){
            rotate([0,0,i*(360/knobRidgeQty)]) translate([knobOuterDia/2,0,0]) cylinder(d=knobRidgeDia,h=knobThickness);
        } // outer ridges
        for (i=[0:1:24]){
            rotate([0,0,i*(360/24)]) translate([knobInnerDia/2,0,0]) cylinder(d=0.5,h=knobThickness*0.85);
        } // inner ridges for shaft
        for (i=[0:1:knobRidgeQty/2]){
            rotate([0,0,i*(360/(knobRidgeQty/2))]) translate([knobOuterDia/2-knobRadius*3,0,knobThickness]) rotate([0,90,0]) cylinder(d=knobRidgeDia,h=knobRadius*2);
        } // top ridges
    }
}

module _keyHole(stabilizer=false){
    translate([0,0,plateThickness+0.1]) rotate([180,0,0]) union(){
        translate([0,0,switchPlateThickness/2+0.1]) cube([switchDimension,switchDimension,switchPlateThickness+0.2],center=true);
        translate([0,0,switchPlateThickness+plateThickness]) cube([switchDimension*1.1,switchDimension*1.1,plateThickness*2],center=true);
        if (stabilizer){
            distance=1.6; //Can be adjusted for wider stabilizers
            halfSwitch = switchNominal/2;
            // Left
            translate([halfSwitch+distance,1.47-halfSwitch,0]){
                // Right Side Large Hole
                cube([6.75,12.3,10]);
                // Side hole for notch
                translate([5.75,3.23,0]) cube([1.825,3.175,10]);
                // Top Notch
                translate([1.725,11.3,0]) cube([3.3,2.2,10]);
            }
            // Right
            translate([-halfSwitch-6.75-distance,1.47-halfSwitch,0]){
                // Left Side Large Hole
                cube([6.75,12.3,10]);
                // Side hole for notch
                translate([-0.825,3.23,0]) cube([1.825,3.175,10]);
                // Top Notch
                translate([1.725,11.3,0]) cube([3.3,2.2,10]);
            }
            // Thin out for clip
            translate([-halfSwitch-6.75-distance-1,1.47-halfSwitch-1,switchPlateThickness]) cube([32.75,17.0,plateThickness]);
            // Center shaft for bar
            translate([-halfSwitch-distance-2,4.7-halfSwitch,0]) cube([distance*2+20,4.6,plateThickness*2]);
        }
    }
}

module _frameworkControlBoard(){
    difference() {
        union() {
            // 4 posts for the board to rest on
            translate([fwc_BoardClearance,fwc_BoardClearance,0]) cylinder(d2=fwc_insertDia*2,d1=fwc_insertDia*2.5,h=fwc_boardPlateClearance);
            translate([fwc_BoardClearance+fwc_holeSpacingX,fwc_BoardClearance,0]) cylinder(d2=fwc_insertDia*2,d1=fwc_insertDia*2.5,h=fwc_boardPlateClearance);
            translate([fwc_BoardClearance-2,fwc_BoardClearance+fwc_holeSpacingY+2,0]) cylinder(d2=fwc_insertDia*0.75,d1=fwc_insertDia,h=fwc_boardPlateClearance); //Button is to close for a screw, so just a post to rest on is enough
            translate([fwc_BoardClearance+fwc_holeSpacingX,fwc_BoardClearance+fwc_holeSpacingY,0]) cylinder(d2=fwc_insertDia*2,d1=fwc_insertDia*2.5,h=fwc_boardPlateClearance);
        }
        // Hole for an insert for 3 of the 4 posts
        translate([fwc_BoardClearance,fwc_BoardClearance,-0.01]) cylinder(d=fwc_insertDia,h=fwc_boardPlateClearance+0.1);
        translate([fwc_BoardClearance+fwc_holeSpacingX,fwc_BoardClearance,-0.01]) cylinder(d=fwc_insertDia,h=fwc_boardPlateClearance+0.1);
        translate([fwc_BoardClearance+fwc_holeSpacingX,fwc_BoardClearance+fwc_holeSpacingY,-0.01]) cylinder(d=fwc_insertDia,h=fwc_boardPlateClearance+0.1);
    }
    %rotate([90,0,0]) translate([49.5,5,-2]) import("ControlBoard.stl"); //Reference
}

module _frameworkControlBoardCut(){
    difference(){
        union(){
            translate([fwc_buttonSpacingX,fwc_buttonSpacingY,-plateThickness]) cylinder(d=fwc_buttonDia,h=plateThickness*4); // Button Cutout
            translate([fwc_usbSpacingX,fwc_usbSpacingY,fwc_usbSpacingZ]) cube([fwc_usbX,5,fwc_usbY]); //USB-C Cutout
            translate([fwc_lightSpacingX,fwc_lightSpacingY,-plateThickness]) for(i=[0:1:fwc_lightQty-1]){
                translate([i*fwc_lightSpacingDiff,0,0]) cylinder(d=fwc_lightDia,h=plateThickness*4);
            } // LED Cutouts
            translate([fwc_switchSpacingX,fwc_switchSpacingY,fwc_switchSpacingZ]) cube([fwc_switchX,5,fwc_switchY]); // Switch Cutout

            // Switch labels
            translate([32,32.1,0]) rotate([-90,180,0]) _text("USB");
            translate([50,32.1,0]) rotate([-90,180,0]) _text("BLE");

            // BLE connection labels
            translate([16.5,25,-1.5]) rotate([0,180,0]) _text("1");
            translate([21.5,25,-1.5]) rotate([0,180,0]) _text("2");
            translate([26.5,25,-1.5]) rotate([0,180,0]) _text("3");
            translate([31.5,25,-1.5]) rotate([0,180,0]) _text("4");
        }
    }
}

module _button(){
    union(){
        cylinder(d=fwc_buttonDia*2,h=fwc_buttonSpacing);
        translate([0,0,fwc_buttonSpacing]) cylinder(d=fwc_buttonDia*.9,h=plateThickness+1);
    }
}

module _switch(){
    difference(){
        union(){
            cube([fwc_switchX+fwc_switchTravel*1.5,1,fwc_switchY+3],center=true);
            translate([0,-2,0]) cube([fwc_switchSize*6,5,fwc_switchSize*2],center=true);
            translate([0,plateThickness/2+1,0]) cube([fwc_switchX-fwc_switchTravel,plateThickness+2,fwc_switchY-1],center=true);
        }
        translate([0,-4,0]) cube([fwc_switchSize,fwc_switchSize*2,fwc_switchSize],center=true);
    }
}

module _batteryStrap(){
    difference(){
        hull(){
            translate([0,-fwc_insertDia+1,0]) cylinder(d=fwc_insertDia*2,h=plateThickness/2);
            translate([0,batteryWidth+plateThickness/2+fwc_insertDia+1,0]) cylinder(d=fwc_insertDia*2,h=plateThickness/2);
        }
        translate([0,-fwc_insertDia+1,2]) cylinder(d=batteryHoleDia,h=batteryHeight,center=true);
        translate([0,batteryWidth+plateThickness/2+fwc_insertDia+1,2]) cylinder(d=batteryHoleDia,h=batteryHeight,center=true);
    }
}

module _batteryBox(){
    difference(){
        union(){
            cube([batteryDepth+plateThickness/2,plateThickness/2,batteryHeight]);
            cube([plateThickness/2,batteryWidth+plateThickness/2,batteryHeight]);
            translate([0,batteryWidth+plateThickness/2,0]) cube([batteryDepth+plateThickness/2,plateThickness/2,batteryHeight]);
            translate([batteryDepth+plateThickness/2,0,0]) cube([plateThickness/2,batteryWidth+plateThickness,batteryHeight]);

            translate([batteryDepth/2+plateThickness,-fwc_insertDia+1,0]) cylinder(d=fwc_insertDia*2,h=batteryHeight);
            translate([batteryDepth/2+plateThickness,batteryWidth+plateThickness/2+fwc_insertDia+1,0]) cylinder(d=fwc_insertDia*2,h=batteryHeight);
        }
        translate([batteryDepth/2+plateThickness,-fwc_insertDia+1,2]) cylinder(d=fwc_insertDia,h=batteryHeight);
        translate([batteryDepth/2+plateThickness,batteryWidth+plateThickness/2+fwc_insertDia+1,2]) cylinder(d=fwc_insertDia,h=batteryHeight);
    }
}

module _bottom(){
    difference(){
        union(){
            cube([bodyWidth,bodyDepth,plateThickness]);
            translate([10,bodyDepth-plateThickness,plateThickness]) cube([bodyWidth-20,plateThickness,10]);
            translate([2,bodyDepth-32.6,plateThickness*.75]) _frameworkControlBoard();
            // translate([bodyWidth-batteryDepth-8,bodyDepth-batteryWidth-12,plateThickness]) _batteryBox();

            // Outer rim; mounting hole posts will interfeer, disabling for now until there is a need for these
            // translate([plateThickness,plateThickness,plateThickness]) cube([bodyWidth-plateThickness*2,1,1]);
            // translate([plateThickness,plateThickness,plateThickness]) cube([1,bodyDepth-plateThickness*4-bodyTopDepth,1]);
            // translate([bodyWidth-plateThickness-1,plateThickness,plateThickness]) cube([1,bodyDepth-plateThickness*4-bodyTopDepth,1]);

            // translate([plateThickness+1,bodyDepth-plateThickness,plateThickness]) rotate([0,0,180]) cube([1,bodyTopDepth-plateThickness*4,1]);
            // translate([bodyWidth-plateThickness,bodyDepth-plateThickness,plateThickness]) rotate([0,0,180]) cube([1,bodyTopDepth-plateThickness*4,1]);
        }
        translate([2,bodyDepth-32.6,plateThickness*.75]) _frameworkControlBoardCut();

        // feet
        translate([bodyFeetDia,bodyFeetDia,-0.01]) cylinder(d=bodyFeetDia,h=plateThickness/2);
        translate([bodyWidth-bodyFeetDia,bodyFeetDia,-0.01]) cylinder(d=bodyFeetDia,h=plateThickness/2);
        translate([bodyFeetDia,bodyDepth-bodyFeetDia*2,-0.01]) cylinder(d=bodyFeetDia,h=plateThickness/2);
        translate([bodyWidth-bodyFeetDia,bodyDepth-bodyFeetDia*2,-0.01]) cylinder(d=bodyFeetDia,h=plateThickness/2);

        // Holes to secure top
        translate([bodyWidth-2*m2_5InsertDia,2*m2_5InsertDia,-0.01]) cylinder(d2=m2Dia,d1=m2HeadDia,h=plateThickness+0.1);
        translate([bodyWidth-2*m2_5InsertDia,(bodyDepth-bodyTopDepth)*.8,-0.01]) cylinder(d2=m2Dia,d1=m2HeadDia,h=plateThickness+0.1);
        translate([25,59,-0.01]) cylinder(d2=m2Dia,d1=m2HeadDia,h=plateThickness+0.1);
        translate([bodyTopDepth*.75,bodyDepth-bodyTopDepth+5,-0.01]) cylinder(d2=m2Dia,d1=m2HeadDia,h=plateThickness+0.1);
    }
}

module _topOld(){
    union(){
        difference(){
            union(){
                hull(){
                    translate([bodyRadius,bodyRadius,0]) cylinder(r=bodyRadius,h=0.01);
                    translate([bodyWidth-bodyRadius,bodyRadius,0]) cylinder(r=bodyRadius,h=0.01);
                    translate([bodyRadius,bodyDepth-bodyRadius,0]) cylinder(r=bodyRadius,h=0.01);
                    translate([bodyWidth-bodyRadius,bodyDepth-bodyRadius,0]) cylinder(r=bodyRadius,h=0.01);
                    translate([bodyRadius,bodyRadius,bodyThickness-plateThickness-bodyRadius]) sphere(r=bodyRadius);
                    translate([bodyWidth-bodyRadius,bodyRadius,bodyThickness-plateThickness-bodyRadius]) sphere(r=bodyRadius);
                    translate([bodyRadius,bodyDepth-bodyRadius,bodyThickness-plateThickness-bodyRadius]) sphere(r=bodyRadius);
                    translate([bodyWidth-bodyRadius,bodyDepth-bodyRadius,bodyThickness-plateThickness-bodyRadius]) sphere(r=bodyRadius);
                } // Horizontal part of body
                hull(){
                    intersection(){
                        translate([0,bodyDepth-bodyTopDepth,bodyThickness-bodyRadius-plateThickness]) rotate([180-bodyTopAngle,0,0]) hull(){
                            translate([bodyRadius,0,0]) sphere(r=bodyRadius);
                            translate([bodyWidth-bodyRadius,0,0]) sphere(r=bodyRadius);
                            translate([bodyRadius,70,0]) sphere(r=bodyRadius);
                            translate([bodyWidth-bodyRadius,70,0]) sphere(r=bodyRadius);
                        }
                        translate([0,bodyDepth-bodyTopDepth*1.2,0]) hull(){
                            cube([bodyWidth,1,50]);
                            translate([bodyRadius,bodyTopDepth*1.2-bodyRadius,0]) cylinder(r=bodyRadius,h=50);
                            translate([bodyWidth-bodyRadius,bodyTopDepth*1.2-bodyRadius,0]) cylinder(r=bodyRadius,h=50);
                        } // Intersection to only allow the part over the base to render
                    }
                    translate([0,bodyDepth-bodyTopDepth*1.2,0]) hull(){
                        cube([bodyWidth,1,1]);
                        translate([bodyRadius,bodyTopDepth*1.2-bodyRadius,0]) cylinder(r=bodyRadius,h=1);
                        translate([bodyWidth-bodyRadius,bodyTopDepth*1.2-bodyRadius,0]) cylinder(r=bodyRadius,h=1);
                    }
                }
            }
            translate([plateThickness,plateThickness,-0.01]) cube([bodyWidth-plateThickness*2,bodyDepth-plateThickness*2,bodyThickness-plateThickness*2]); // Horizonal material removal
            hull(){
                intersection(){
                    translate([plateThickness,bodyDepth-bodyTopDepth+plateThickness*2,bodyThickness-bodyRadius-plateThickness]) rotate([180-bodyTopAngle,0,0]) cube([bodyWidth-plateThickness*2,70,1]);
                    translate([plateThickness,bodyDepth-bodyTopDepth*1.2+plateThickness,0]) cube([bodyWidth-plateThickness*2,bodyTopDepth*1.2-plateThickness*2,50]); // Intersection to only allow the part over the base to render
                }
                translate([plateThickness,bodyDepth-bodyTopDepth*1.2,0]) cube([bodyWidth-plateThickness*2,bodyTopDepth*1.2-plateThickness,1]);
            }
            rows=[[1,1.25,1.25,1.25,2.75],
                [1,2.25,1,1,1,1],
                [1,1.75,1,1,1,1,1],
                [1,1.5,1,1,1,1,1],
                [1,1,1,1,1,1,1],
                [1,1,1,1,1,1,1]];
            translate([-keycapDimension/2-3,1,bodyThickness-plateThickness*2]) for (i = [0:len(rows) - 1]) {
                row = rows[i];
                for (j = [0:len(row) - 1]) {
                    prev_sum = sum_up_to_index(row, j);
                    // Note: the "+1" here             ↓ is needed to keep the spacing between the holes correct, unsure why, believe there is an error on my calc somewhere
                    val = (prev_sum * (keycapDimension+1)) - (prev_sum-1 * switchGap) + (row[j]*keycapDimension/2);
                    echo(prev_sum, ";", val);
                    translate([val+keycapDimension/2,(i + 0.5) * keycapDimension+3,-0.01]){
                        if (row[j] > 2){
                            _keyHole(true);
                        } else {
                            _keyHole(false);
                        }
                    }
                }
            } // Top key array
            angleRows=[[1,1,1,1,1],
                    [1,1,1,1,1]];
            translate([knobOuterDia*.8,bodyDepth-bodyTopDepth,bodyThickness-bodyRadius-plateThickness]) rotate([180-bodyTopAngle,0,0]){
                for (i = [0:len(angleRows) - 1]) {
                    row = angleRows[i];
                    for (j = [0:len(row) - 1]) {
                        prev_sum = sum_up_to_index(row, j);
                        // Note: the "+1" here             ↓ is needed to keep the spacing between the holes correct, unsure why, believe there is an error on my calc somewhere
                        val = (prev_sum * (keycapDimension+1)) - (prev_sum-1 * switchGap) + (row[j]*keycapDimension/2);
                        echo(prev_sum, ";", val);
                        translate([val+keycapDimension/2,(i + 0.5) * keycapDimension+3,-0.01]){
                            if (i==1 && j==4){
                                // Encoder spot
                                cylinder(d=encoderDia,h=5,center=true);
                            } else if (row[j] > 2){
                                rotate([0,0,0]) translate([0,0,-1.5]) _keyHole(true);
                            } else {
                                rotate([0,0,0]) translate([0,0,-1.5]) _keyHole(false);
                            }
                        }
                    }
                }
            } // Angled switches and top right encoder
            translate([knobOuterDia*0.5,bodyDepth-bodyTopDepth,bodyThickness-bodyRadius-plateThickness]) rotate([180-bodyTopAngle,0,0]) translate([0,knobOuterDia*0.55,0]) cylinder(d=encoderDia,h=5,center=true);
            translate([10,bodyDepth-plateThickness-0.01,-0.01]) cube([bodyWidth-20,plateThickness+0.1,10]); // Cutout for bottom controller plate
        }
        // Following add support for printing/use
        translate([0,bodyDepth-bodyTopDepth,bodyThickness/2-plateThickness/2]) for (i=[0:2]) {
            translate([bodyWidth/3*(i+0.5),0,0]) cube([bodyWidth/8,3,bodyThickness-plateThickness],center=true);
        }
        translate([022.0,23,bodyThickness/2-plateThickness/2]) cylinder(d=4,bodyThickness-plateThickness,center=true);
        translate([068.0,23,bodyThickness/2-plateThickness/2]) cylinder(d=4,bodyThickness-plateThickness,center=true);
        translate([095.0,17,bodyThickness/2-plateThickness/2]) cylinder(d=4,bodyThickness-plateThickness,center=true);
        translate([111.5,43,bodyThickness/2-plateThickness/2]) cylinder(d=4,bodyThickness-plateThickness,center=true);
        translate([025.0,50,bodyThickness/2-plateThickness/2]) cylinder(d=4,bodyThickness-plateThickness,center=true);
        translate([092.0,61,bodyThickness/2-plateThickness/2]) cylinder(d=4,bodyThickness-plateThickness,center=true);
        translate([048.0,79,bodyThickness/2-plateThickness/2]) cylinder(d=4,bodyThickness-plateThickness,center=true);
        translate([078.0,99,bodyThickness/2-plateThickness/2]) cylinder(d=4,bodyThickness-plateThickness,center=true);
        translate([040.0,99,bodyThickness/2-plateThickness/2]) cylinder(d=4,bodyThickness-plateThickness,center=true);
        translate([116.5,99,bodyThickness/2-plateThickness/2]) cylinder(d=4,bodyThickness-plateThickness,center=true);
    }
}

module _connectionSupport(insert=false){
    difference(){
        cube([m2_5InsertDia*3,m2_5InsertDepth,bodyThickness-plateThickness]);
        translate([m2_5InsertDia*1.5,m2_5InsertDepth/2,(bodyThickness-plateThickness)/2]) rotate([-90,0,0]){
            if (insert){
                // Its an insert so use insert dia
                cylinder(d=m2_5InsertDia,h=m2_5InsertDepth+0.1,center=true);
            } else {
                // Its a through hole
                cylinder(d=m2_5Dia,h=m2_5InsertDepth+0.1,center=true);
            }
        }
    }
}

module _buttomConnection(){
    difference() {
        cylinder(d=m2InsertDia*2.5,h=bodyThickness-plateThickness);
        translate([0,0,-plateThickness-2]) cylinder(d=m2InsertDia,h=bodyThickness);
    }
}

module _topAngle(){
    union(){
        difference(){
            hull(){
                cube([bodyWidth,bodyTopDepth,1]);
                // translate([0,0,bodyThickness-plateThickness-1]) cube([bodyWidth,bodyTopDepth,1]);
                translate([0,0,bodyThickness-plateThickness-1]) intersection(){
                    rotate([180-bodyTopAngle,0,0]) cube([bodyWidth,bodyTopDepth*1.5,1]);
                    cube([bodyWidth,bodyTopDepth,bodyTopDepth]);
                }
            } // Main body
            translate([plateThickness,-0.01,-0.01]) hull(){
                cube([bodyWidth-plateThickness*2,bodyTopDepth-plateThickness,1]);
                // #translate([0,0,bodyThickness-plateThickness*2-1]) cube([bodyWidth-plateThickness*2,bodyTopDepth-plateThickness,1]);
                translate([0,0,bodyThickness-plateThickness*2-1]) intersection(){
                    rotate([180-bodyTopAngle,0,0]) cube([bodyWidth-2*plateThickness,bodyTopDepth*1.5,1]);
                    cube([bodyWidth-2*plateThickness,bodyTopDepth-plateThickness,bodyTopDepth]);
                }
            } // Main cutout

            translate([0,0,bodyThickness-plateThickness]) rotate([180-bodyTopAngle,0,0]){
                // Bottom left corner of the angled part of the plate
                angleRows=[[1,1,1,1,1],[1,1,1,1,1]];
                translate([35,4,-plateThickness+0.1]){
                    for (i = [0:len(angleRows) - 1]) {
                        row = angleRows[i];
                        for (j = [0:len(row) - 1]) {
                            prev_sum = sum_up_to_index(row, j);
                            // Note: the "+1" here             ↓ is needed to keep the spacing between the holes correct, unsure why, believe there is an error on my calc somewhere
                            val = (prev_sum * (keycapDimension+1)) - (prev_sum-1 * switchGap) + (row[j]*keycapDimension/2);
                            echo(prev_sum, ";", val);
                            translate([val+keycapDimension/2,(i + 0.5) * keycapDimension+3,-0.01]){
                                if (i==1 && j==4){
                                    // Encoder spot
                                    cylinder(d=encoderDia,h=5,center=false);
                                } else if (row[j] > 2){
                                    _keyHole(true);
                                } else {
                                    _keyHole(false);
                                }
                            }
                        }
                    }
                } // Angled switches and top right encoder
                translate([knobOuterDia*0.5,knobOuterDia*0.6,-1]) cylinder(d=encoderDia,h=5,center=true); // Big knob
            }
            translate([10,bodyTopDepth-plateThickness-0.1,-0.01]) cube([bodyWidth-20,plateThickness+0.2,10]); // Cutout for bottom controller plate
        }
        // connection points
        translate([plateThickness,0,0]) _connectionSupport();
        translate([bodyWidth-plateThickness-m2_5InsertDia*3,0,0]) _connectionSupport();
        translate([bodyWidth/2-m2_5InsertDia*1.5,0,0]) _connectionSupport();

        translate([bodyTopDepth*.75,5,0]) _buttomConnection();
        // Extra to actually connect to body
        hull(){
            translate([bodyTopDepth*.75,5,bodyThickness-plateThickness-1]) cylinder(d=10,h=1);
            translate([bodyTopDepth*.75,6,bodyThickness-plateThickness+1]) rotate([180-bodyTopAngle,0,0]) cube([10,8,1],center=true);
        }
        
    }
}

module _top(){
    union(){
        difference(){
            union(){
                hull(){
                    translate([bodyRadius,bodyRadius,0]) cylinder(r=bodyRadius,h=0.01);
                    translate([bodyWidth-bodyRadius,bodyRadius,0]) cylinder(r=bodyRadius,h=0.01);
                    translate([0,bodyDepth-bodyTopDepth-1,0]) cube([1,1,bodyThickness-plateThickness]);
                    translate([bodyWidth-1,bodyDepth-bodyTopDepth-1,0]) cube([1,1,bodyThickness-plateThickness]);
                    translate([bodyRadius,bodyRadius,bodyThickness-plateThickness-bodyRadius]) sphere(r=bodyRadius);
                    translate([bodyWidth-bodyRadius,bodyRadius,bodyThickness-plateThickness-bodyRadius]) sphere(r=bodyRadius);
                    // #translate([bodyRadius,bodyDepth-bodyTopDepth-bodyRadius,bodyThickness-plateThickness-bodyRadius]) sphere(r=bodyRadius);
                    // #translate([bodyWidth-bodyRadius,bodyDepth-bodyTopDepth-bodyRadius,bodyThickness-plateThickness-bodyRadius]) sphere(r=bodyRadius);
                } // Horizontal part of body
            }
            translate([plateThickness,plateThickness,-0.01]) cube([bodyWidth-plateThickness*2,bodyDepth-plateThickness*2,bodyThickness-plateThickness*2]); // Horizonal material removal
            rows=[[1,1.25,1.25,1.25,2.75],
                [1,2.25,1,1,1,1],
                [1,1.75,1,1,1,1,1],
                [1,1.5,1,1,1,1,1],
                [1,1,1,1,1,1,1],
                [1,1,1,1,1,1,1]];
            translate([-keycapDimension/2-3,1,bodyThickness-plateThickness*2]) for (i = [0:len(rows) - 1]) {
                row = rows[i];
                for (j = [0:len(row) - 1]) {
                    prev_sum = sum_up_to_index(row, j);
                    // Note: the "+1" here             ↓ is needed to keep the spacing between the holes correct, unsure why, believe there is an error on my calc somewhere
                    val = (prev_sum * (keycapDimension+1)) - (prev_sum-1 * switchGap) + (row[j]*keycapDimension/2);
                    echo(prev_sum, ";", val);
                    translate([val+keycapDimension/2,(i + 0.5) * keycapDimension+3,-0.01]){
                        if (row[j] > 2){
                            _keyHole(true);
                        } else {
                            _keyHole(false);
                        }
                    }
                }
            } // Top key array
        }

        // connection points
        translate([plateThickness,bodyDepth-bodyTopDepth-m2_5InsertDepth,0]) _connectionSupport(true);
        translate([bodyWidth-plateThickness-m2_5InsertDia*3,bodyDepth-bodyTopDepth-m2_5InsertDepth,0]) _connectionSupport(true);
        translate([bodyWidth/2-m2_5InsertDia*1.5,bodyDepth-bodyTopDepth-m2_5InsertDepth,0]) _connectionSupport(true);

        // Supports
        translate([022.0,23,bodyThickness/2-plateThickness/2]) cylinder(d=4,bodyThickness-plateThickness,center=true);
        translate([068.0,23,bodyThickness/2-plateThickness/2]) cylinder(d=4,bodyThickness-plateThickness,center=true);
        translate([111.5,43,bodyThickness/2-plateThickness/2]) cylinder(d=4,bodyThickness-plateThickness,center=true);
        translate([092.0,61,bodyThickness/2-plateThickness/2]) cylinder(d=4,bodyThickness-plateThickness,center=true);
        translate([048.0,79,bodyThickness/2-plateThickness/2]) cylinder(d=4,bodyThickness-plateThickness,center=true);
        translate([078.0,99,bodyThickness/2-plateThickness/2]) cylinder(d=4,bodyThickness-plateThickness,center=true);
        translate([040.0,99,bodyThickness/2-plateThickness/2]) cylinder(d=4,bodyThickness-plateThickness,center=true);
        translate([116.5,99,bodyThickness/2-plateThickness/2]) cylinder(d=4,bodyThickness-plateThickness,center=true);

        // Mounts for bottom connection
        translate([bodyWidth-2*m2_5InsertDia,2*m2_5InsertDia,0]) _buttomConnection();
        translate([bodyWidth-2*m2_5InsertDia,(bodyDepth-bodyTopDepth)*.8,0]) _buttomConnection();
        translate([25,59,0]) _buttomConnection();
    }
}

if (partRender == "knob"){
    _knob();
} else if (partRender == "top"){
    _top();
    // translate([0,bodyDepth-bodyTopDepth]) _topAngle();
} else if (partRender == "bottom"){
    _bottom();
} else if (partRender == "button"){
    _button();
} else if (partRender == "switch"){
    _switch();
} else if (partRender == "batterystrap"){
    _batteryStrap();
} else if (partRender == "assembly"){
    _bottom();
    translate([0,0,plateThickness]) _top();
} else {
    assert(false);
}

