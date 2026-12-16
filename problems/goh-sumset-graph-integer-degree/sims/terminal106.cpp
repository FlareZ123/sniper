// Exact finite regression of the terminal-slack and AP plateau theorems.
#include <algorithm>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <numeric>
#include <vector>
using U=uint64_t;
int sz(U x){return __builtin_popcountll(x);}
std::vector<int> pts(U x){std::vector<int> a;while(x){a.push_back(__builtin_ctzll(x));x&=x-1;}return a;}
U sum(U a,U b){U s=0;for(int x:pts(b))s|=a<<x;return s;}
bool ap(U b){auto v=pts(b);for(size_t i=2;i<v.size();++i)if(v[i]-v[i-1]!=v[1]-v[0])return false;return true;}
int main(){uint64_t all=0,overlap=0,high=0,plateau=0,blueap=0,two=0;for(int D=1;D<=14;++D){U full=(1ull<<(D+1))-1;for(U A=1;A<=full;++A){if(!(A&1)||!(A&(1ull<<D)))continue;int gcd=0;for(int x:pts(A))gcd=std::gcd(gcd,x);if(gcd!=1)continue;for(U B=(A-1)&A;B;B=(B-1)&A){U C=A^B;int m=sz(B),n=sz(C);if(!C||m<2)continue;++all;U bb=sum(B,B),bc=sum(B,C),S=bb|bc;int d=n-1;for(int x:pts(C))d=std::min(d,sz(C&~(S>>x)&~(1ull<<x)));int g=sz(S)-sz(A);if(m==2&&g==2){auto b=pts(B);int w=b[1]-b[0];assert(sz(A&~(A>>w))==2);++two;}if(!(bb&bc))continue;++overlap;assert(d<=g);if(d<m)continue;++high;int h=g-d;assert((h==0&&m<=2)||(h>0&&(m<=2*h+2||m+1<=4*h)));if(g==2*m-2){++plateau;if(ap(B)){++blueap;assert(m==2);}if(m>=5)assert(d+(m+4)/4<=2*m-2);if(m>=3)assert(d<2*m-2);}}}}std::cout<<"all="<<all<<" overlap="<<overlap<<" high="<<high<<" overlapping plateau="<<plateau<<" AP overlapping plateau="<<blueap<<" two-run="<<two<<"\n";}
