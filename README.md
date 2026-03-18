# The Geometry of Bézier Curves in Typography

An exploration of how Bézier curves and linear transformations underpin the design of digital typefaces. This project constructs a stylized capital letter "A" using quadratic and cubic Bézier curves, then applies rotation, scaling, and shear transformations to demonstrate how vector font systems like TrueType and PostScript manipulate letterforms geometrically.

## Overview

Modern typography relies on parametric curves to represent smooth, scalable letterforms. This project bridges the mathematics of linear algebra with practical applications in type design — showing how a handful of control points and transformation matrices produce the full range of weights, widths, and styles found in a typeface family.

**Topics covered:**
- Quadratic and cubic Bézier curve construction
- Matrix representation of linear transformations
- Rotation, scaling, and shear applied to control points
- Geometric interpretation of italic and bold styles

## Files

| File | Description |
|------|-------------|
| `Bezier_Curves_Typography.pdf` | Full written report with figures and mathematical derivations |
| `Bezier_Curves_Typography.tex` | LaTeX source for the report |
| `Bezier_Curves_Typography.m` | MATLAB script — runs all computations and generates figures |
| `Bezier_Curves_Typography.mlx` | MATLAB Live Script version |
| `Bezier_Curves_Typography.md` | Markdown source |
| `figure1_original.png` | Letter "A" with labeled control points |
| `figure2_rotation.png` | 15° counterclockwise rotation |
| `figure3_scaling.png` | Non-uniform scaling (bold-compressed style) |
| `figure4_shear.png` | Horizontal shear k = 0.3 (italic style) |
| `figure5_shear_extra.png` | Horizontal shear k = 0.6 (stronger italic) |

## Running the MATLAB Code

```matlab
% In MATLAB, navigate to the project directory and run:
Bezier_Curves_Typography
```

This generates all five figures showing the original letterform and each transformation.

## Transformations

The letter "A" is built from three Bézier segments and subjected to the following transformations:

**Rotation — 15° counterclockwise**
```
R = [ cos θ  -sin θ ]
    [ sin θ   cos θ ]
```

**Scaling — horizontal 1.2 × vertical 0.8**
```
S = [ 1.2   0  ]
    [  0   0.8 ]
```

**Shear — italic style (k = 0.3)**
```
H = [ 1   k ]
    [ 0   1 ]
```

## Control Points

**Left leg (cubic Bézier):** (0,0) → (0.3,2) → (0.6,4) → (2,6)

**Right leg (cubic Bézier):** (2,6) → (3.4,4) → (3.7,2) → (4,0)

**Crossbar (quadratic Bézier):** (1,2.5) → (2,2.8) → (3,2.5)

## Regenerating the PDF

```bash
pdflatex Bezier_Curves_Typography.tex
pdflatex Bezier_Curves_Typography.tex  # run twice to resolve references
```

## Author

Adam M. Nuccio
