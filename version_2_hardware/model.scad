// switch Dimensions
plateThickness = 3.0;
switchPlateThickness = 1.5;
switchDimension = 13.9; //going 0.1mm below spec seems to hold better in PLA
switchNominal = 14.0;
switchGap = 5.05;
keycapDimension = 19.05;

// Electronics
microController = "Framework"; //["Framework", "ProMicro", "KB2040"]

// Framework Control Board
fwc_holeDia = 2.5;
fwc_holeBottomLeft = [0,0];
fwc_holeTopLeft = [0,17.6];
fwc_holeBottomRight = [85.1,0];
fwc_holeTopRight = [85.1,17.6];


/*[Render Settings]*/
// Preview Polly count
PreviewPolly = 50; //[10:1:100]
// Render Polly count
RenderPolly = 200; //[50:1:1000]
$fn = $preview ? PreviewPolly : RenderPolly;

module _keyHole(stabilizer=false){
    union(){
        translate([0,0,switchPlateThickness/2+0.1]) cube([switchDimension,switchDimension,switchPlateThickness+0.2],center=true);
        translate([0,0,switchPlateThickness+plateThickness]) cube([switchDimension*1.1,switchDimension*1.1,plateThickness*2],center=true);
        if (stabilizer){
            distance=1.6; //Can be used for wider stabilizers
            halfSwitch = switchNominal/2;

            // Left
            translate([halfSwitch+distance,1.47-halfSwitch,0]){
                // Right Side Large Hole
                cube([6.75,12.3,10]);
                // Side hole for notch
                translate([5.75,3.23,0]) cube([1.825,3.175,10]);
                // Top Notch
                translate([1.725,11.3,0]) cube([3.3,2.2,10]);
                // Thin out for clip
                // #translate([-1,-1,switchPlateThickness]) cube([8.75,16.3,plateThickness]);
            }

            // Right
            translate([-halfSwitch-6.75-distance,1.47-halfSwitch,0]){
                // Left Side Large Hole
                cube([6.75,12.3,10]);
                // Side hole for notch
                translate([-0.825,3.23,0]) cube([1.825,3.175,10]);
                // Top Notch
                translate([1.725,11.3,0]) cube([3.3,2.2,10]);
                // Thin out for clip
                #translate([-1,-1,switchPlateThickness]) cube([32.75,17.0,plateThickness]); // TODO: make this not left/right specific
            }

            // Center shaft for bar
            translate([-halfSwitch-distance-2,4.7-halfSwitch,0]) cube([distance*2+20,4.6,plateThickness*2]);



        }
    }

}

difference() {
    cube([keycapDimension*2,keycapDimension*3.2,plateThickness]);
    // for (i=[0:1:2]) {
    //     for (j=[0:1:2]) {
    //         translate([keycapDimension*(i+0.5),keycapDimension*(j+0.5),-0.01]) {
    //             // cube([switchDimension,switchDimension,plateThickness+0.02],center=true);
    //             _keyHole();
    //         }
    //     }
    // }
    for (i=[0:1:2]) {
        translate([keycapDimension*(1),keycapDimension*(i+0.5),-0.01]) {
            _keyHole(true);
        }
    }
}

// translate([0,0,20]) _keyHole(true);

