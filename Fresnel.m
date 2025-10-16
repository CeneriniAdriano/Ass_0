% Fresnel reflection coeffients
function [GaTE,GaTM,ph_GaTE, ph_GaTM]= Fresnel(theta,n1,n2)

% input in degree
theta_rad = deg2rad(theta);



% TE Polarization

% check interface
if n1 <= n2 
    GaTE_lower_n1  = (n1.*cos(theta_rad) - sqrt(n2^2 - n1^2.*(sin(theta_rad).^2)))./(n1.*cos(theta_rad) + sqrt(n2^2 - n1^2.*(sin(theta_rad).^2)));
    GaTE_lower_n1_phase = rad2deg(-2*pi + angle(GaTE_lower_n1)) ; % -180 deg - real negative
    GaTE = GaTE_lower_n1;
    ph_GaTE = GaTE_lower_n1_phase;
else
   % critical angle is valid for both the polarizations
   critical_ang = asin(n2/n1);
   if theta_rad <= critical_ang
       GaTE_higher_n1 = (n1.*cos(theta_rad) - sqrt(n2^2 - n1^2.*(sin(theta_rad).^2)))./(n1.*cos(theta_rad) + sqrt(n2^2 - n1^.2*(sin(theta_rad).^2)));
       GaTE_higher_n1_phase = rad2deg(angle(GaTE_higher_n1));
       % GaTE_higher_n1_phase = 0; % deg - real positive
       ph_GaTE = GaTE_higher_n1_phase;
   else
       GaTE_higher_n1 = abs((n1.*cos(theta_rad) - sqrt(n2^2 - n1^2.*(sin(theta_rad).^2)))./(n1.*cos(theta_rad) + sqrt(n2^2 - n1^2.*(sin(theta_rad).^2)))); % modulus 1 - ratio btw 2 complex conjugate numbers
       ph_GaTE = rad2deg( - angle((n1.*cos(theta_rad) - sqrt(n2^2 - n1^2.*(sin(theta_rad).^2)))./(n1.*cos(theta_rad) + sqrt(n2^2 - n1^2.*(sin(theta_rad).^2)))));
       % GaTE_higher_n1_phase = 2.*atan(sqrt(n2^2 - n1^2*(sin(theta_rad).^2))./n1*cos(theta_rad));
   end
   GaTE = GaTE_higher_n1;
   % GaTE_higher_n1_phase = angle((n1*cos(theta_rad) - sqrt(n2^2 - n1^2*(sin(theta_rad).^2)))./(n1*cos(theta_rad) + sqrt(n2^2 - n1^2*(sin(theta_rad).^2))));
end


% TM Polarization

% Brew_ang = atan(n2/n1);
% check interface
if n1 <= n2 
    GaTM_lower_n1 = (( n1.*sqrt(n2^2 - n1^2.*(sin(theta_rad).^2)) - n2^2.*cos(theta_rad) ))./( n2^2.*cos(theta_rad) + n1.*sqrt(n2^2 - n1^2.*(sin(theta_rad).^2)));
    GaTM_lower_n1_phase = rad2deg(angle(GaTM_lower_n1)) ;
    % if theta_rad < Brew_ang
    % GaTM_lower_n1_phase = -180; % deg - real negative
    % else
    %     GaTM_lower_n1_phase = 0; % deg - real positive
    % end

    GaTM = GaTM_lower_n1;
    ph_GaTM = GaTM_lower_n1_phase ;
else
    % critical angle is valid for both the polarizations
    critical_ang = asin(n2/n1);
    if theta_rad <= critical_ang 
        GaTM_higher_n1 = (( n1.*sqrt(n2^2 - n1^2.*(sin(theta_rad).^2)) - n2^2.*cos(theta_rad) ))./( n2^2.*cos(theta_rad) + n1.*sqrt(n2^2 - n1^2.*(sin(theta_rad).^2)));
        GaTM_higher_n1_phase = rad2deg(angle(GaTM_higher_n1)); % deg - real negative
        ph_GaTM = GaTM_higher_n1_phase;
    
        % if theta_rad < Brew_ang
        %     GaTM_higher_n1_phase = -180; % deg - real negative
        % else
        %     GaTM_higher_n1_phase = 0; % deg - real positive
        % end

    else
        GaTM_higher_n1 = abs((( n1.*sqrt(n2^2 - n1^2.*(sin(theta_rad).^2)) - n2^2.*cos(theta_rad) ))./( n2^2.*cos(theta_rad) + n1.*sqrt(n2^2 - n1^2.*(sin(theta_rad).^2))));  % modulus 1 - ratio btw 2 complex conjugate numbers
        GaTM_higher_n1_phase = rad2deg( - angle((( n1.*sqrt(n2^2 - n1^2.*(sin(theta_rad).^2)) - n2^2.*cos(theta_rad) ))./( n2^2.*cos(theta_rad) + n1.*sqrt(n2^2 - n1^2.*(sin(theta_rad).^2))))); 
        ph_GaTM = GaTM_higher_n1_phase;
    end
    GaTM = GaTM_higher_n1;
end
 
if n1 == n2
% % % %     GaTE = 0;
% % % %     GaTM = 0;
    ph_GaTE = 0;
    ph_GaTM = 0;
% % % % else
% % % %     % do nothing
end

