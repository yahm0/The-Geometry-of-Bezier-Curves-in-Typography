%% The Geometry of Bezier Curves in Typography
% Constructing and Transforming the Letter 'A'
% Course: MAS 3105 - Computational Linear Algebra
% Student: Adam M. Nuccio



%% Section 1: Define Control Points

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

% Compute curves using the Bezier function
L = bezierCurve(P, t);      % Left leg
Rleg = bezierCurve(Q, t);   % Right leg
Xbar = bezierCurve(R, t);   % Crossbar

% Plot original letter
figure('Name', 'Original Letter A', 'NumberTitle', 'off');
hold on;
plot(L(:,1), L(:,2), 'b-', 'LineWidth', 2);
plot(Rleg(:,1), Rleg(:,2), 'b-', 'LineWidth', 2);
plot(Xbar(:,1), Xbar(:,2), 'b-', 'LineWidth', 2);
% Plot control points
plot(P(:,1), P(:,2), 'ro', 'MarkerSize', 6, 'MarkerFaceColor', 'r');
plot(Q(:,1), Q(:,2), 'ro', 'MarkerSize', 6, 'MarkerFaceColor', 'r');
plot(R(:,1), R(:,2), 'ro', 'MarkerSize', 6, 'MarkerFaceColor', 'r');
axis equal;
grid on;
xlabel('x');
ylabel('y');
title('Original Bezier Letter A');
legend('Left Leg', 'Right Leg', 'Crossbar', 'Control Points', 'Location', 'best');
hold off;

%% Section 4: Define Transformation Matrices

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
title('Rotation Applied (15 degrees)');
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
% Show original vs transformed control points for rotation 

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

