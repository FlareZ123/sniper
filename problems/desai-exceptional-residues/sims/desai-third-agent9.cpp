// Exact exhaustive sorted excess tuples for the finite tails of Theorem 2.
#include <array>
#include <iostream>
using I=long long;
I E(int s, I n, I t, I u, I v) {
  I d=(s+3)*(2*s+3)*(2*s+5), m=(t-n)/2, h=(v+4*u-19*t+14*n)/12;
  return 45*(s-1)*n*(n-1)*(n-2)*(n-3)-60*(s+1)*(2*s+3)*(n-2)*(n-3)*m+20*d*m*(m-1)-24*d*h;
}
std::array<I,4> x{}; I seen=0,zeros=0;void dfs(int s,int pos,I min,I rem,I n,I t,I u,I v){
 if(pos==s){if(rem)return;seen++;if(E(s,n,t,u,v)==0){zeros++;std::cout<<s<<' '<<n<<" :";for(int j=0;j<s;j++)std::cout<<' '<<x[j];std::cout<<'\n';}return;}
 if(pos==s-1){if(rem<min)return;x[pos]=rem;dfs(s,pos+1,rem,0,n,t+rem*rem,u+rem*rem*rem,v+rem*rem*rem*rem);return;}
 for(I y=min;y*(s-pos)<=rem;y++){x[pos]=y;dfs(s,pos+1,y,rem-y,n,t+y*y,u+y*y*y,v+y*y*y*y);}
}
int main(){for(int s=2;s<=4;s++){seen=zeros=0;int b=s==2?9:s==3?40:300;for(int n=4;n<b;n++)dfs(s,0,0,n,n,0,0,0);std::cerr<<"s="<<s<<" tested="<<seen<<" zeros="<<zeros<<'\n';}}
