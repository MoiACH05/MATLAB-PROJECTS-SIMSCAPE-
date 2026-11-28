%% Parametros de Servovalvula_modelo.slx

%% Entrada
t_esc = 0.1;            % [s]
V_ini = 0;              % [V]
V_fin = 0.5;            % [V]
V_amp = 0;              % [V]
f_sen = 1;              % [Hz]

%% Circuito electrico
R_bob = 100;            % [ohm]
L_bob = 0.2;            % [H]

%% Accionamiento
Ki        = 0.1;        % [mm/mA]
tau_v     = 5e-3;       % [s]
xv_max    = 1e-3;       % [m]
xv_max_mm = 1;          % [mm]

%% Valvula
Cd     = 0.61;
A_max  = 2.5e-6;        % [m^2]
A_leak = 1e-10;         % [m^2]
Re_c   = 150;
Ps     = 10e6;          % [Pa]

%% Aceite
rho      = 870;         % [kg/m^3]
nu       = 32e-6;       % [m^2/s]
beta_e   = 1.0e9;       % [Pa]
air_frac = 0;

%% Cilindro
A_A     = pi/4*0.040^2;               % [m^2]
A_B     = pi/4*(0.040^2 - 0.020^2);   % [m^2]
carrera = 0.20;                       % [m]
y0      = 0.10;                       % [m]
V0      = 5e-5;                       % [m^3]
p0_A    = 101325 + 5e6;               % [Pa]
p0_B    = 101325 + 5e6*A_A/A_B;       % [Pa]
k_tope  = 1e9;                        % [N/m]
c_tope  = 5e5;                        % [N*s/m]

%% Carga
m_c = 50;               % [kg]
b_c = 1000;             % [N*s/m]

%% Control PID
usar_PID = 0;           % 0 = lazo abierto, 1 = control de posicion
t_ref    = 0.1;         % [s]
y_ref_mm = 150;         % [mm]
Kp_pos   = 0.1;         % [V/mm]
V_max    = 1.0;         % [V]

%% Simulacion
T_sim   = 1.0;          % [s]
MaxStep = 1e-4;         % [s]
