#include <cassert>
#include <cstdint>
#include <iostream>
#include <numeric>
using I=int64_t;
I mod(I a,I m){I r=a%m;return r<0?r+m:r;}
I inverse(I a,I m){I b=m,u=1,v=0;while(b){I q=a/b,t=a-q*b;a=b;b=t;t=u-q*v;u=v;v=t;}assert(a==1);return mod(u,m);}
int main(){uint64_t tests=0;for(I h=2;h<=80;h++){I m=h*h+h+1,n=h*h*h+h,a=h*h*h,b=n-1,D=h*h*h*h*(h+1)-h;assert(std::gcd(m,n)==1&&D==(n-h)*m-n&&D/a==m-2);I inv=inverse(n%m,m);for(I r=0;r<m;r++)for(I s=0;s<m;s++){I z=D-a*r-b*s;bool e=z>=0&&z>=n*mod(z*inv,m);bool disjoint=mod(h*(s-r),m)>r&&mod(h*(r-s),m)>s;assert(e==disjoint);if(r<=h&&s<=h)assert(e==(r!=s));tests++;}}std::cout<<"PASS "<<tests<<" ordered pairs, h=2..80\n";}
