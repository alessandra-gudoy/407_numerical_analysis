% myexp.m -- function for computing y=exp(x) using a Taylor series

function [y, Nterms] = myexp(x)
    oldsum = 0;
    newsum = 1;
    term = 1;
    n = 0;
    
    while newsum~=oldsum
        n = n+1;

        term = term*x/n;
        
        oldsum = newsum;
        newsum = newsum + term;
    end

Nterms = n + 1;
y = newsum;