#define main symmetry_main
#include "golden_weighted_sym72.cpp"
#undef main
int rot3(int x,int a){return ((x<<a)|(x>>(3-a)))&7;}
int avail3(int m,int S){int a=7;for(int z=S;z;z&=z-1)a&=~rot3(m,__builtin_ctz(z));return a;}
int main(){U tests=0,hits=0;array<R,25> B;for(int i=0;i<25;i++)B[i]=binompoly(i);for(int z=0;z<2187;z++){int a[7],t=z;for(int i=0;i<7;i++){a[i]=(1<<(t%3+1))-1;t/=3;} // representatives 1,3,7
for(int b=1;b<8;b++){R total{};for(int X=0;X<8;X++){int leaf=0;for(int i=0;i<5;i++)leaf+=__builtin_popcount(avail3(a[i],X));int U=avail3(a[5],X),V=avail3(a[6],X);R pair{};for(int Y=U;;Y=(Y-1)&U){pair=add(pair,mul(xp(__builtin_popcount(Y)),B[__builtin_popcount(V&avail3(b,Y))]));if(!Y)break;}total=add(total,mul(mul(xp(__builtin_popcount(X)),B[leaf]),pair));}tests++;if(zero(total)){hits++;cout<<"WITNESS "<<z<<" "<<b<<endl;}}}cout<<"P3 exact "<<tests<<" hits="<<hits<<endl;return 0;}
