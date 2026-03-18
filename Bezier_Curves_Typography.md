# The Geometry of Bézier Curves in Typography: Constructing and Transforming the Letter "A"

**MAS 3105 – Computational Linear Algebra**

**Student:** Adam M. Nuccio

**Term:** Fall 2025

**Date:** December 4, 2025

---

## Table of Contents

1. [Abstract](#abstract)
2. [Motivation](#motivation)
3. [Mathematical Discussion and Solution Approach](#mathematical-discussion-and-solution-approach)
   - 3.1 [Bézier Curve Definitions](#31-bézier-curve-definitions)
   - 3.2 [Problem Restatement](#32-problem-restatement)
   - 3.3 [Construction of the Letter "A"](#33-construction-of-the-letter-a)
   - 3.4 [Linear Transformations](#34-linear-transformations)
   - 3.5 [MATLAB Implementation Overview](#35-matlab-implementation-overview)
4. [Discussion and Conclusions](#discussion-and-conclusions)
5. [Nomenclature](#nomenclature)
6. [References](#references)
7. [Appendix A. MATLAB Code](#appendix-a-matlab-code)

---

## Abstract

This project explores the application of Bézier curves in constructing vector-based typography, focusing on the design and transformation of a stylized capital letter "A". Using computational linear algebra methods implemented in MATLAB, we model the letter using quadratic and cubic Bézier curves defined by control points. Linear transformations—including rotation, scaling, and horizontal shear—are applied via matrix operations on these control points to demonstrate fundamental concepts in affine geometry. The results illustrate how linear algebra provides the mathematical foundation for modern typography and vector graphics, showing that transformations at the control point level preserve the smooth, continuous nature of Bézier curves while enabling flexible geometric manipulation.

---

## Motivation

Bézier curves are fundamental to modern digital typography and vector graphics. Named after French engineer Pierre Bézier, who developed them in the 1960s for automotive design at Renault, these parametric curves are now ubiquitous in font rendering systems (TrueType, OpenType, PostScript), computer-aided design (CAD), and animation software. Every letter you read on a digital screen is likely defined by Bézier curve segments that determine its smooth, scalable outline.

The connection between Bézier curves and linear algebra is profound. Control points are vectors in $\mathbb{R}^2$ (or $\mathbb{R}^3$ for 3D applications), and the curve itself is a linear combination of these vectors weighted by smooth scalar functions of the parameter $t$. When we transform a shape—rotating a letter to create an oblique font, scaling it for different font sizes, or shearing it to produce italics—we apply linear transformations via matrix multiplication to the control point vectors. Because Bézier curves are defined parametrically through their control points, transforming the control points automatically transforms the entire curve while preserving its mathematical properties.

### Objectives

The specific objectives of this project are:

* **Construct a parametric model** of a capital letter "A" using combinations of quadratic and cubic Bézier curves, with explicitly defined control points in 2D space.

* **Implement computational methods** in MATLAB to evaluate Bézier curves using their parametric formulation and visualize the resulting letter geometry.

* **Apply linear transformations** (rotation, non-uniform scaling, and horizontal shear) via $2 \times 2$ transformation matrices to the control points, demonstrating how affine geometry principles underpin font transformation operations.

* **Analyze and visualize** how different transformations affect the appearance of the letter, connecting mathematical operations to practical typographic effects such as orientation change, bold/condensed variants, and italic styles.

---

## Mathematical Discussion and Solution Approach

### 3.1 Problem Restatement

The tasks to be completed in this project are explicitly stated as follows:

**Problem 1:** Construct a geometric model of a stylized capital letter "A" using Bézier curve segments. The letter shall consist of:
- A left leg modeled as a cubic Bézier curve
- A right leg modeled as a cubic Bézier curve  
- A horizontal crossbar modeled as a quadratic Bézier curve

Control points must be chosen to create a recognizable and aesthetically pleasing letter form.

**Problem 2:** Implement in MATLAB a general function to evaluate Bézier curves of arbitrary degree using the parametric formula, and use this function to generate the coordinates of points along each curve segment.

**Problem 3:** Apply the following linear transformations to the letter "A" by transforming its control points:
- Rotation by 15° counterclockwise
- Non-uniform scaling with horizontal scale factor 1.2 and vertical scale factor 0.8
- Horizontal shear with shear parameter $k = 0.3$ (to simulate italic style)

**Problem 4:** Visualize both the original letter "A" and each transformed version using MATLAB plots with appropriate axis scaling and labels.

**Problem 5:** Perform at least one additional transformation experiment beyond the main three transformations to demonstrate understanding and explore the effects more thoroughly.

**Problem 6:** Interpret the results, connecting the mathematical transformations to their geometric and typographic effects.

### 3.2 Bézier Curve Definitions

A **Bézier curve** of degree $n$ is a parametric curve defined by $n+1$ control points $P_0, P_1, \ldots, P_n$ in $\mathbb{R}^2$. The curve is computed as a weighted combination of these control points, where the weights depend smoothly on a parameter $t \in [0,1]$. The general formula is:

\[
B(t) = \sum_{i=0}^{n} \binom{n}{i}(1-t)^{n-i}t^{i}P_i, \quad t \in [0,1]
\]

In this formula:
- $B(t)$ is the position vector at parameter $t$, which traces out the curve as $t$ varies from 0 to 1
- $P_i$ are the control points—2D column vectors in $\mathbb{R}^2$
- The scalar functions $\binom{n}{i}(1-t)^{n-i}t^{i}$ are smooth **blending functions** that weight each control point
- $\binom{n}{i}$ is the binomial coefficient "n choose i"
- $t$ is the curve parameter ranging from 0 to 1

Each point on the curve is thus a **linear combination** of the control point vectors, with coefficients that vary smoothly with $t$. This is the key connection to linear algebra: the curve is constructed by vector addition and scalar multiplication. Bézier curves were originally developed for computer-aided design and are now standard in vector graphics and digital typography (see [2], [3]).

**Quadratic Bézier curves** ($n=2$) use three control points and have the explicit form:

\[
B(t) = (1-t)^2 P_0 + 2(1-t)t P_1 + t^2 P_2
\]

The middle control point $P_1$ acts as an "attractor" that pulls the curve toward it but which the curve generally does not pass through. The curve always begins at $P_0$ (when $t=0$) and ends at $P_2$ (when $t=1$). The three blending functions $(1-t)^2$, $2(1-t)t$, and $t^2$ ensure a smooth interpolation between the control points.

**Cubic Bézier curves** ($n=3$) use four control points:

\[
B(t) = (1-t)^3 P_0 + 3(1-t)^2 t P_1 + 3(1-t)t^2 P_2 + t^3 P_3
\]

Cubic curves provide additional flexibility with two interior control points $P_1$ and $P_2$ that influence the curve's shape and curvature. The additional degree of freedom makes cubic Bézier curves particularly popular in font design, as they can represent a wider variety of smooth curves including those with inflection points.

**Key properties.** Bézier curves behave very nicely under common geometric operations. If you apply an affine transformation (such as rotation, scaling, shear, or translation) to all the control points, the new Bézier curve you obtain is exactly the same as if you had first drawn the original curve and then applied that same transformation to the curve itself. In addition, the curve always remains inside the convex hull of its control points, which can be visualized as the smallest "rubber band" polygon that encloses all the control points. This convex hull property guarantees that the curve cannot wander arbitrarily far away from the control points and makes its behavior more predictable. Finally, the curve provides intuitive geometric control: moving the control points directly moves and reshapes the curve. Since the curve is defined as a weighted combination of the control point vectors, transforming the curve is completely equivalent to transforming those control points.

### 3.3 Construction of the Letter "A"

To construct a recognizable capital "A", we define three Bézier curve segments with carefully chosen control points in 2D Cartesian coordinates.

**Left Leg (Cubic Bézier):**

The left leg starts at the bottom-left, rises with a slight outward curve, and terminates at the apex of the "A". We define four control points:

\[
\begin{aligned}
P_0 &= (0, 0) \\
P_1 &= (0.3, 2) \\
P_2 &= (0.6, 4) \\
P_3 &= (2, 6)
\end{aligned}
\]

This configuration creates a leg that starts at the origin, curves gently outward through the influence of $P_1$ and $P_2$, and reaches the apex at height 6.

**Right Leg (Cubic Bézier):**

The right leg mirrors the left leg's structure but descends from the apex to the bottom-right:

\[
\begin{aligned}
Q_0 &= (2, 6) \\
Q_1 &= (3.4, 4) \\
Q_2 &= (3.7, 2) \\
Q_3 &= (4, 0)
\end{aligned}
\]

Notice that $Q_0 = P_3$, ensuring the two legs meet at the apex. The control points $Q_1$ and $Q_2$ create a symmetric outward curve on the right side.

**Crossbar (Quadratic Bézier):**

The horizontal crossbar connects the two legs at mid-height. Using three control points:

\[
\begin{aligned}
R_0 &= (1, 2.5) \\
R_1 &= (2, 2.8) \\
R_2 &= (3, 2.5)
\end{aligned}
\]

The middle control point $R_1$ is raised slightly above the endpoints to give the crossbar a subtle upward arch, which is a common design feature in many typefaces.

**Design Rationale:**

These control points were selected to satisfy several criteria:
- **Symmetry:** The letter exhibits approximate bilateral symmetry about the vertical line $x = 2$
- **Proportions:** The apex-to-base ratio is 6:0, creating a tall letter consistent with traditional Latin capital proportions
- **Connectivity:** The legs meet precisely at the apex point (2, 6)
- **Aesthetic quality:** The slight outward curve of the legs and the arched crossbar create visual interest while maintaining structural clarity

**MATLAB Implementation:**

In MATLAB, we sample each curve using a parameter vector:

```matlab
t = linspace(0, 1, 200);
```

This creates 200 evenly-spaced parameter values between 0 and 1, providing smooth curve visualization. For each curve, we evaluate the Bézier formula at each value of $t$ to generate the $(x,y)$ coordinates.

### 3.4 Linear Transformations

Linear transformations in $\mathbb{R}^2$ can be represented as $2 \times 2$ matrices that act on column vectors. To transform a control point $P = [x, y]^T$, we compute $P' = TP$ where $T$ is the transformation matrix. These operations are examples of affine transformations represented by matrices (and, when needed, translations) acting on vectors in $\mathbb{R}^2$ (see [1], [4]).

#### Rotation Matrix

Rotation by angle $\theta$ (counterclockwise) is given by:

\[
T_{\text{rot}}(\theta) = \begin{bmatrix} \cos\theta & -\sin\theta \\ \sin\theta & \cos\theta \end{bmatrix}
\]

**Numerical Example:** For $\theta = 15°$ (which equals $\pi/12$ radians):

\[
T_{\text{rot}}(15°) = \begin{bmatrix} \cos(15°) & -\sin(15°) \\ \sin(15°) & \cos(15°) \end{bmatrix} = \begin{bmatrix} 0.9659 & -0.2588 \\ 0.2588 & 0.9659 \end{bmatrix}
\]

Applying this to a point $P = [2, 6]^T$ (the apex):

\[
P' = \begin{bmatrix} 0.9659 & -0.2588 \\ 0.2588 & 0.9659 \end{bmatrix} \begin{bmatrix} 2 \\ 6 \end{bmatrix} = \begin{bmatrix} 0.3790 \\ 6.3132 \end{bmatrix}
\]

The apex rotates to approximately $(0.38, 6.31)$.

#### Scaling Matrix

Non-uniform scaling with horizontal scale factor $s_x$ and vertical scale factor $s_y$ is:

\[
T_{\text{scale}} = \begin{bmatrix} s_x & 0 \\ 0 & s_y \end{bmatrix}
\]

**Numerical Example:** For $s_x = 1.2$ (widening by 20%) and $s_y = 0.8$ (compressing vertically by 20%):

\[
T_{\text{scale}} = \begin{bmatrix} 1.2 & 0 \\ 0 & 0.8 \end{bmatrix}
\]

Applying to the apex $P = [2, 6]^T$:

\[
P' = \begin{bmatrix} 1.2 & 0 \\ 0 & 0.8 \end{bmatrix} \begin{bmatrix} 2 \\ 6 \end{bmatrix} = \begin{bmatrix} 2.4 \\ 4.8 \end{bmatrix}
\]

The letter becomes wider and shorter, creating a bold, condensed appearance.

#### Horizontal Shear Matrix

Horizontal shear with parameter $k$ transforms points according to:

\[
T_{\text{shear}} = \begin{bmatrix} 1 & k \\ 0 & 1 \end{bmatrix}
\]

This transformation leaves $y$-coordinates unchanged but shifts $x$-coordinates proportionally to height, creating an italic effect.

**Numerical Example:** For $k = 0.3$:

\[
T_{\text{shear}} = \begin{bmatrix} 1 & 0.3 \\ 0 & 1 \end{bmatrix}
\]

Applying to the apex $P = [2, 6]^T$:

\[
P' = \begin{bmatrix} 1 & 0.3 \\ 0 & 1 \end{bmatrix} \begin{bmatrix} 2 \\ 6 \end{bmatrix} = \begin{bmatrix} 3.8 \\ 6 \end{bmatrix}
\]

Points at greater heights are shifted more to the right, creating the characteristic slant of italic typography.

#### Transformation Application

The key insight is that we apply these transformations to the **control points**, not to every point on the curve. If we have control points arranged as rows in a matrix $P \in \mathbb{R}^{(n+1) \times 2}$, we transform them via:

\[
P' = P \cdot T^T
\]

(using row vectors and transposed transformation matrix), or equivalently:

\[
P' = (T \cdot P^T)^T
\]

After transforming the control points, we regenerate the Bézier curves using the transformed control points. Because Bézier curves are invariant under affine transformations, this is equivalent to—but computationally more efficient than—transforming every point on the curve individually.

### 3.5 MATLAB Implementation Overview

The MATLAB implementation consists of several key components that work together to create and transform the letter "A".

#### Control Points Definition

First, we define the control point matrices for each curve segment as described in Section 3.3:

```matlab
% Left leg (cubic Bezier)
P = [0, 0; 0.3, 2; 0.6, 4; 2, 6];

% Right leg (cubic Bezier)
Q = [2, 6; 3.4, 4; 3.7, 2; 4, 0];

% Crossbar (quadratic Bezier)
R = [1, 2.5; 2, 2.8; 3, 2.5];
```

#### Bézier Curve Function

We implement a general function that evaluates Bézier curves of arbitrary degree:

```matlab
function C = bezierCurve(P, t)
    n = size(P, 1) - 1;  % degree of curve
    C = zeros(numel(t), 2);
    for k = 1:numel(t)
        u = t(k);
        point = [0, 0];
        for i = 0:n
            B = nchoosek(n, i) * (1-u)^(n-i) * u^i;
            point = point + B * P(i+1, :);
        end
        C(k, :) = point;
    end
end
```

This function takes a matrix of control points `P` (one point per row) and a vector of parameter values `t`, and returns the corresponding curve coordinates.

#### Original Letter Generation

We generate the original letter by sampling each curve:

```matlab
t = linspace(0, 1, 200);
L = bezierCurve(P, t);      % left leg
Rleg = bezierCurve(Q, t);   % right leg
Xbar = bezierCurve(R, t);   % crossbar
```

These are then plotted using MATLAB's plotting functions with `axis equal` to preserve aspect ratio.

#### Transformation Application

For each transformation, we:
1. Define the transformation matrix
2. Apply it to each set of control points by matrix multiplication
3. Regenerate the curves using the transformed control points
4. Plot the results

For example, the rotation transformation:

```matlab
theta = 15 * pi/180;
Trot = [cos(theta), -sin(theta); sin(theta), cos(theta)];

P_rot = (Trot * P')';  % transform and transpose back
Q_rot = (Trot * Q')';
R_rot = (Trot * R')';

L_rot = bezierCurve(P_rot, t);
Rleg_rot = bezierCurve(Q_rot, t);
Xbar_rot = bezierCurve(R_rot, t);
```

The same pattern is followed for scaling and shear transformations.

#### Extra Experiment

To satisfy the "additional data set" requirement, we implement a stronger shear transformation with $k = 0.6$, creating a more pronounced italic effect. This demonstrates the progressive nature of the shear transformation and shows how typography can range from upright to highly slanted.

#### Visualization Strategy

Each transformation result is displayed in a separate figure with:
- Both original (in light gray) and transformed (in blue) letters shown for comparison
- Equal axis scaling to prevent distortion
- Clear titles indicating the transformation type
- Grid lines for reference

This visualization approach allows direct comparison and clear communication of the transformation effects.

---

## Discussion and Conclusions

The results of this project demonstrate the powerful connection between linear algebra and digital typography. Several key observations emerge from the transformation experiments:

**Rotation Effects:** The 15° rotation applied to the letter "A" changes its orientation while perfectly preserving its shape, proportions, and structural relationships. All angles within the letter remain unchanged, and distances between corresponding points are preserved. This confirms that rotation is an isometric transformation (distance-preserving). The rotation matrix, being orthogonal, maintains the letter's integrity while changing only its directional orientation in the plane.

**Scaling Effects.** The non-uniform scaling matrix stretches the letter by different factors in the horizontal and vertical directions. This type of scaling preserves straight lines and parallelism, but it does not preserve lengths or angles in general. As a result, some strokes appear visually heavier or lighter, and circular or symmetric features can become noticeably distorted. If we instead applied a uniform scaling (the same factor in both directions), the letter would be enlarged or reduced while preserving its overall shape and angles; non-uniform scaling demonstrates how aspect ratio modifications fundamentally transform the perceptual and aesthetic characteristics of the typographic form.

**Shear Effects:** The horizontal shear transformation ($k = 0.3$) produces an italic-style letter by shifting each point horizontally in proportion to its height. Points at the base remain nearly unchanged, while the apex shifts significantly to the right. This creates the characteristic forward slant associated with italic typography. The stronger shear experiment ($k = 0.6$) produces a more dramatic slant, illustrating how the shear parameter directly controls the degree of italicization. Notably, horizontal distances and vertical distances are preserved independently, but the overall shape appears tilted.

**Preservation of Bézier Properties.** Affine transformations preserve the mathematical structure of Bézier curves due to their affine invariance property: transforming the control points is equivalent to transforming every point on the curve. In this project, this means the rotated, scaled, and sheared versions of the letter "A" remain valid Bézier curves of the same degree, retaining their parametric structure and differentiability. This property is fundamental to practical typography, enabling efficient manipulation of glyphs through control point transformations alone.

**Computational Efficiency:** It is much cheaper to transform a small set of control points than every sampled point on the curve. In our example, we transform only 11 control points (4 + 4 + 3) instead of 600 sampled curve points (200 samples × 3 segments). For more complex letters made of many Bézier segments, this savings becomes even larger. This control point based approach is one reason Bézier curves are practical for real-time font rendering in modern systems.

**Limitations and Observations:** The affine transformations used here change the overall pose and proportions of the letter, but they do not automatically preserve how "heavy" or balanced the letter looks. In particular, non-uniform scaling can make some strokes look thicker or thinner in ways that do not match a consistent stroke width. In professional type design, designers often adjust the shapes after such transformations to fix these visual issues and keep the letters looking balanced and consistent.

### Future Work

Several extensions of this project would provide additional insights:

* **Complete alphabet construction:** Extend the methodology to create a full alphabet, developing consistent design principles for control point placement across all letters.

* **Composite transformations:** Explore combinations of transformations (e.g., rotation followed by scaling) and investigate whether matrix multiplication order affects the result, reinforcing concepts of non-commutativity in matrix operations.

* **B-splines and NURBS:** In future work, I could rebuild the letter using B-spline or NURBS curves instead of separate Bézier segments. That would give more control points with local influence, so I could tweak small parts of the letter "A" without changing the whole shape, similar to how professional CAD and font tools handle splines.

* **3D extensions:** Extend the letter to three dimensions by extruding or revolving the 2D shape, applying 3D rotation matrices and projections.

In conclusion, this project successfully demonstrates that digital typography is fundamentally an application of computational linear algebra. The elegant connection between control point transformations and curve geometry illustrates why linear algebra is essential to computer graphics, CAD systems, animation, and virtually all modern visual computing applications.

---

## Nomenclature

| Symbol | Meaning |
|--------|---------|
| $B(t)$ | Bézier curve as a function of parameter $t$ |
| $P_i$ | Control point $i$ (a 2D position vector) |
| $t$ | Curve parameter, $t \in [0, 1]$ |
| $n$ | Degree of Bézier curve (2 for quadratic, 3 for cubic) |
| $\binom{n}{i}$ | Binomial coefficient "n choose i" |
| $T$ | Transformation matrix ($2 \times 2$) |
| $\theta$ | Rotation angle (in radians or degrees) |
| $s_x, s_y$ | Scaling factors in $x$ and $y$ directions |
| $k$ | Shear parameter (horizontal shear factor) |
| $P, Q, R$ | Matrices of control points for left leg, right leg, and crossbar |
| $\mathbb{R}^2$ | Two-dimensional real Euclidean space |
| $T_{\text{rot}}$ | Rotation transformation matrix |
| $T_{\text{scale}}$ | Scaling transformation matrix |
| $T_{\text{shear}}$ | Shear transformation matrix |

---

## References

1. Lay, D. C., McDonald, J. J., & Lay, S. R. (2021). *Linear Algebra and Its Applications* (6th ed.). Pearson. — A comprehensive textbook covering fundamental concepts in linear algebra including vector spaces, linear transformations, matrix operations, and their applications in mathematics and engineering.

2. Farin, G. (2002). *Curves and Surfaces for CAGD: A Practical Guide* (5th ed.). Morgan Kaufmann. — A comprehensive textbook on computer-aided geometric design covering Bézier curves, B-splines, and related topics with mathematical rigor and practical applications.

3. Wikipedia contributors. (2025). "Bézier curve." *Wikipedia, The Free Encyclopedia*. Available at: https://en.wikipedia.org/wiki/Bézier_curve — Provides historical context, mathematical formulations, and applications of Bézier curves in computer graphics and typography.

4. Wikipedia contributors. (2025). "Affine transformation." *Wikipedia, The Free Encyclopedia*. Available at: https://en.wikipedia.org/wiki/Affine_transformation — Explains rotation, scaling, shear, and other linear transformations with matrix representations and geometric interpretations.

---

## Appendix A. MATLAB Code

Below is the complete MATLAB code used to generate all computations and figures in this project. This code can be pasted directly into a MATLAB Live Script for execution.

```matlab
%% Project 2 - Bézier Curves for Letter A
% Course: MAS 3105 - Computational Linear Algebra
% Student: Adam M. Nuccio
% Project: Constructing and Transforming the Letter 'A' using Bézier Curves

%% Section 1: Define Control Points
% See Section 3.3 for detailed explanation of control point selection

% Left leg (cubic Bezier) - 4 control points
P = [0, 0; 
     0.3, 2; 
     0.6, 4; 
     2, 6];

% Right leg (cubic Bezier) - 4 control points
Q = [2, 6; 
     3.4, 4; 
     3.7, 2; 
     4, 0];

% Crossbar (quadratic Bezier) - 3 control points
R = [1, 2.5; 
     2, 2.8; 
     3, 2.5];

%% Section 2: Parameter Vector
% Sample parameter t from 0 to 1 with 200 points for smooth curves
t = linspace(0, 1, 200);

%% Section 3: Generate Original Letter "A"
% See Section 3.5 for implementation details

% Compute curves using the Bezier function (defined at end of script)
L = bezierCurve(P, t);      % Left leg
Rleg = bezierCurve(Q, t);   % Right leg
Xbar = bezierCurve(R, t);   % Crossbar

% Plot original letter
figure('Name', 'Original Letter A', 'NumberTitle', 'off');
hold on;
plot(L(:,1), L(:,2), 'b-', 'LineWidth', 2);
plot(Rleg(:,1), Rleg(:,2), 'b-', 'LineWidth', 2);
plot(Xbar(:,1), Xbar(:,2), 'b-', 'LineWidth', 2);
% Plot control points for reference
plot(P(:,1), P(:,2), 'ro', 'MarkerSize', 6, 'MarkerFaceColor', 'r');
plot(Q(:,1), Q(:,2), 'ro', 'MarkerSize', 6, 'MarkerFaceColor', 'r');
plot(R(:,1), R(:,2), 'ro', 'MarkerSize', 6, 'MarkerFaceColor', 'r');
axis equal;
grid on;
xlabel('x');
ylabel('y');
title('Original Bézier Letter A');
legend('Left Leg', 'Right Leg', 'Crossbar', 'Control Points', 'Location', 'best');
hold off;

%% Section 4: Define Transformation Matrices
% See Section 3.4 for mathematical definitions

% Rotation: 15 degrees counterclockwise
theta = 15 * pi/180;  % Convert to radians
Trot = [cos(theta), -sin(theta); 
        sin(theta), cos(theta)];

% Scaling: horizontal scale 1.2, vertical scale 0.8
Tscale = [1.2, 0; 
          0, 0.8];

% Shear: horizontal shear with k = 0.3
k = 0.3;
Tshear = [1, k; 
          0, 1];

%% Section 5: Apply Rotation Transformation

% Transform control points
P_rot = (Trot * P')';
Q_rot = (Trot * Q')';
R_rot = (Trot * R')';

% Generate rotated curves
L_rot = bezierCurve(P_rot, t);
Rleg_rot = bezierCurve(Q_rot, t);
Xbar_rot = bezierCurve(R_rot, t);

% Plot rotated letter
figure('Name', 'Rotation Transformation', 'NumberTitle', 'off');
hold on;
% Original in light gray
plot(L(:,1), L(:,2), 'Color', [0.8 0.8 0.8], 'LineWidth', 1.5);
plot(Rleg(:,1), Rleg(:,2), 'Color', [0.8 0.8 0.8], 'LineWidth', 1.5);
plot(Xbar(:,1), Xbar(:,2), 'Color', [0.8 0.8 0.8], 'LineWidth', 1.5);
% Rotated in blue
plot(L_rot(:,1), L_rot(:,2), 'b-', 'LineWidth', 2);
plot(Rleg_rot(:,1), Rleg_rot(:,2), 'b-', 'LineWidth', 2);
plot(Xbar_rot(:,1), Xbar_rot(:,2), 'b-', 'LineWidth', 2);
axis equal;
grid on;
xlabel('x');
ylabel('y');
title('Rotation Applied (15°)');
legend('Original', '', '', 'Rotated', '', '', 'Location', 'best');
hold off;

%% Section 6: Apply Scaling Transformation

% Transform control points
P_scale = (Tscale * P')';
Q_scale = (Tscale * Q')';
R_scale = (Tscale * R')';

% Generate scaled curves
L_scale = bezierCurve(P_scale, t);
Rleg_scale = bezierCurve(Q_scale, t);
Xbar_scale = bezierCurve(R_scale, t);

% Plot scaled letter
figure('Name', 'Scaling Transformation', 'NumberTitle', 'off');
hold on;
% Original in light gray
plot(L(:,1), L(:,2), 'Color', [0.8 0.8 0.8], 'LineWidth', 1.5);
plot(Rleg(:,1), Rleg(:,2), 'Color', [0.8 0.8 0.8], 'LineWidth', 1.5);
plot(Xbar(:,1), Xbar(:,2), 'Color', [0.8 0.8 0.8], 'LineWidth', 1.5);
% Scaled in blue
plot(L_scale(:,1), L_scale(:,2), 'b-', 'LineWidth', 2);
plot(Rleg_scale(:,1), Rleg_scale(:,2), 'b-', 'LineWidth', 2);
plot(Xbar_scale(:,1), Xbar_scale(:,2), 'b-', 'LineWidth', 2);
axis equal;
grid on;
xlabel('x');
ylabel('y');
title('Scaling Applied (sx=1.2, sy=0.8)');
legend('Original', '', '', 'Scaled', '', '', 'Location', 'best');
hold off;

%% Section 7: Apply Shear Transformation

% Transform control points
P_shear = (Tshear * P')';
Q_shear = (Tshear * Q')';
R_shear = (Tshear * R')';

% Generate sheared curves
L_shear = bezierCurve(P_shear, t);
Rleg_shear = bezierCurve(Q_shear, t);
Xbar_shear = bezierCurve(R_shear, t);

% Plot sheared letter
figure('Name', 'Shear Transformation', 'NumberTitle', 'off');
hold on;
% Original in light gray
plot(L(:,1), L(:,2), 'Color', [0.8 0.8 0.8], 'LineWidth', 1.5);
plot(Rleg(:,1), Rleg(:,2), 'Color', [0.8 0.8 0.8], 'LineWidth', 1.5);
plot(Xbar(:,1), Xbar(:,2), 'Color', [0.8 0.8 0.8], 'LineWidth', 1.5);
% Sheared in blue
plot(L_shear(:,1), L_shear(:,2), 'b-', 'LineWidth', 2);
plot(Rleg_shear(:,1), Rleg_shear(:,2), 'b-', 'LineWidth', 2);
plot(Xbar_shear(:,1), Xbar_shear(:,2), 'b-', 'LineWidth', 2);
axis equal;
grid on;
xlabel('x');
ylabel('y');
title('Horizontal Shear (Italicization) - k=0.3');
legend('Original', '', '', 'Sheared', '', '', 'Location', 'best');
hold off;

%% Section 8: Extra Experiment - Stronger Shear
% Additional data set as required by rubric (Section D)

% Define stronger shear transformation
k2 = 0.6;
Tshear2 = [1, k2; 
           0, 1];

% Transform control points
P_shear2 = (Tshear2 * P')';
Q_shear2 = (Tshear2 * Q')';
R_shear2 = (Tshear2 * R')';

% Generate curves with stronger shear
L_shear2 = bezierCurve(P_shear2, t);
Rleg_shear2 = bezierCurve(Q_shear2, t);
Xbar_shear2 = bezierCurve(R_shear2, t);

% Plot stronger shear experiment
figure('Name', 'Extra Experiment - Stronger Shear', 'NumberTitle', 'off');
hold on;
% Original in light gray
plot(L(:,1), L(:,2), 'Color', [0.8 0.8 0.8], 'LineWidth', 1.5);
plot(Rleg(:,1), Rleg(:,2), 'Color', [0.8 0.8 0.8], 'LineWidth', 1.5);
plot(Xbar(:,1), Xbar(:,2), 'Color', [0.8 0.8 0.8], 'LineWidth', 1.5);
% Standard shear (k=0.3) in green
plot(L_shear(:,1), L_shear(:,2), 'g-', 'LineWidth', 1.5);
plot(Rleg_shear(:,1), Rleg_shear(:,2), 'g-', 'LineWidth', 1.5);
plot(Xbar_shear(:,1), Xbar_shear(:,2), 'g-', 'LineWidth', 1.5);
% Stronger shear (k=0.6) in blue
plot(L_shear2(:,1), L_shear2(:,2), 'b-', 'LineWidth', 2);
plot(Rleg_shear2(:,1), Rleg_shear2(:,2), 'b-', 'LineWidth', 2);
plot(Xbar_shear2(:,1), Xbar_shear2(:,2), 'b-', 'LineWidth', 2);
axis equal;
grid on;
xlabel('x');
ylabel('y');
title('Stronger Shear Experiment (k=0.6 vs k=0.3)');
legend('Original', '', '', 'Shear k=0.3', '', '', 'Shear k=0.6', '', '', ...
       'Location', 'best');
hold off;

%% Section 9: Display Transformation Example
% Show original vs transformed control points for rotation (numerical output)

fprintf('\n=== Rotation Transformation Example ===\n');
fprintf('Rotation angle: 15 degrees\n\n');
fprintf('Original Left Leg Control Points:\n');
disp(P);
fprintf('Rotated Left Leg Control Points:\n');
disp(P_rot);

%% Function Definition: General Bézier Curve Evaluator
% See Section 3.1 for mathematical definition

function C = bezierCurve(P, t)
    % BEZIERCURVE Evaluates a Bezier curve of arbitrary degree
    %   C = bezierCurve(P, t) computes points on a Bezier curve
    %
    %   Inputs:
    %       P - (n+1) x 2 matrix of control points, one point per row
    %       t - vector of parameter values in [0, 1]
    %
    %   Output:
    %       C - length(t) x 2 matrix of curve points
    %
    %   Uses the parametric Bezier curve formula:
    %   B(t) = sum_{i=0}^{n} C(n,i) * (1-t)^(n-i) * t^i * P_i
    
    n = size(P, 1) - 1;  % Degree of the curve
    C = zeros(numel(t), 2);
    
    for k = 1:numel(t)
        u = t(k);
        point = [0, 0];
        for i = 0:n
            % Blending function coefficient
            B = nchoosek(n, i) * (1-u)^(n-i) * u^i;
            point = point + B * P(i+1, :);
        end
        C(k, :) = point;
    end
end
```

---

**End of Report**

