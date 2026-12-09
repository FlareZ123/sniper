#define RANK3_HIGH_SYM_LIBRARY
#include "rank3_highsym20.cpp"
int main(){initfield();rel::prepare(); using namespace rel;
 for(int power:{5,25}){
 array<M,3> rs;for(int z=0;z<3;z++){int a=p5[z];M m{};for(int j=0;j<4;j++){int b=j<3?mu[a][p5[j]]:powE(a,power);for(int i=0;i<3;i++){m[4*i+j]=b%5;b/=5;}}rs[z]=m;}
 int best=N;for(auto l:lines()){auto a=triple(rs[0],rs[1],rs[2],l.a),b=triple(rs[0],rs[1],rs[2],l.b),c=triple(rs[0],rs[1],rs[2],l.c);
 for(int i=0;i<5;i++)for(int j=0;j<5;j++)for(int k=0;k<5;k++)for(int h=0;h<5;h++)if(mod(i*h-j*k)){auto f=i?i:j?j:k?k:h;if(f!=1)continue;Trans t;assert(canonicalize(rel::comb(a,b,i,j),rel::comb(a,b,k,h),t)==4);int co=encode(transform_matrix(t,c));best=min(best,co);}}
 cout<<"SEMILINEAR_POWER "<<power<<" CODE "<<best<<endl;}
}
