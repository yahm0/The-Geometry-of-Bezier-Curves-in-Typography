# The Geometry of Bézier Curves in Typography

**Course:** MAS 3105 – Computational Linear Algebra  
**Student:** Adam M. Nuccio  
**Term:** Fall 2025  
**Date:** December 4, 2025

## 📁 Project Files

This project contains all deliverables on Bézier curves and linear transformations applied to typography.

### Main Deliverables

1. **Bezier_Curves_Typography.pdf** ✅
   - Complete professional PDF report (22 pages)
   - Includes: Title page, Table of Contents, Abstract, Motivation, Mathematical Discussion, Conclusions, Nomenclature, References, and Appendix A with MATLAB code
   - Includes 5 embedded MATLAB-generated figures
   - Ready for submission

2. **Bezier_Curves_Typography.m** ✅
   - Complete MATLAB script with all computations
   - Can be run directly in MATLAB or pasted into a Live Script (.mlx)
   - Generates 5 figures showing original and transformed letter "A"

### Source Files

- **Bezier_Curves_Typography.md** - Original Markdown source (can be edited if needed)
- **Bezier_Curves_Typography.tex** - LaTeX source (for regenerating PDF if edits needed)

### How to Use

#### For Submission:
1. **Submit the PDF:** `Bezier_Curves_Typography.pdf` - This is your complete report
2. **Submit MATLAB code:** Either:
   - Submit `Bezier_Curves_Typography.m` directly, OR
   - Open `Bezier_Curves_Typography.m` in MATLAB and save as `.mlx` (Live Script format)

#### To Run the MATLAB Code:
1. Open MATLAB
2. Navigate to this project directory
3. Run: `Bezier_Curves_Typography`
4. The script will generate 5 figures:
   - Original Letter A with control points
   - Rotation transformation (15°)
   - Scaling transformation (1.2 × 0.8)
   - Shear transformation (k=0.3, italicization)
   - Extra experiment: Stronger shear (k=0.6)

#### To Convert .m to .mlx (Live Script):
1. Open `Bezier_Curves_Typography.m` in MATLAB
2. Go to **File → Save As**
3. Change file type to **"MATLAB Live Code Files (*.mlx)"**
4. Save as `Bezier_Curves_Typography.mlx`

#### To Regenerate PDF (if you make edits):
```bash
pdflatex Bezier_Curves_Typography.tex
pdflatex Bezier_Curves_Typography.tex  # Run twice for references
```

## 📊 Project Summary

This project demonstrates:
- Constructing a stylized capital letter "A" using quadratic and cubic Bézier curves
- Applying linear transformations (rotation, scaling, shear) via matrix operations on control points
- Visualizing and interpreting the geometric effects of transformations
- Connecting linear algebra theory to practical applications in typography and vector graphics

## ✅ Rubric Alignment

The deliverables are designed to meet all grading criteria:

- **Content (50 pts):** All tasks restated and completed with correct math and clear work shown
- **Background (15 pts):** Strong motivation section with 4 quality references
- **Format (10 pts):** Exact engineering structure with all required sections
- **Technology (10 pts):** MATLAB for all computations + extra shear experiment + numerical output
- **Writing (15 pts):** Clear explanations connecting theory to practice

## 🔧 Control Points Used

**Left Leg (Cubic Bézier):**
- P₀ = (0, 0)
- P₁ = (0.3, 2)
- P₂ = (0.6, 4)
- P₃ = (2, 6)

**Right Leg (Cubic Bézier):**
- Q₀ = (2, 6)
- Q₁ = (3.4, 4)
- Q₂ = (3.7, 2)
- Q₃ = (4, 0)

**Crossbar (Quadratic Bézier):**
- R₀ = (1, 2.5)
- R₁ = (2, 2.8)
- R₂ = (3, 2.5)

## 📐 Transformations Applied

1. **Rotation:** 15° counterclockwise
2. **Scaling:** Horizontal 1.2, Vertical 0.8 (bold compressed)
3. **Shear:** k = 0.3 (italic style)
4. **Extra:** k = 0.6 (stronger italic)

---

**Note:** All files are consistent - the control points, transformation parameters, and numerical examples match exactly between the report and MATLAB code.

