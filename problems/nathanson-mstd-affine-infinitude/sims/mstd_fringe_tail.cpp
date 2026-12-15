#include <array>
#include <cstdint>
#include <cstdio>
#include <cstdlib>
#include <algorithm>
using U=uint64_t;
int h,w;U mask;std::array<U,40> co;U row(U a,U b){U s=0;for(U x=a;x;x&=x-1){int i=__builtin_ctzll(x);s|=b<<i;}return s&mask;}
void visit(U holes,int cnt){U L=mask&~((holes&((1ULL<<(w-1))-1))<<1),R=mask&~((holes>>(w-1))<<1);int ls=w-__builtin_popcountll(row(L,L)),rs=w-__builtin_popcountll(row(R,R)),d=w-__builtin_popcountll(row(L,R));if(2*d>ls+rs){co[cnt]++;}}
void gen(int i,int cnt,U holes){visit(holes,cnt);if(cnt==h)return;for(int j=i;j<2*(w-1);j++)gen(j+1,cnt+1,holes|(1ULL<<j));}
int main(int argc,char**argv){int maxh=argc>1?atoi(argv[1]):10;for(h=1;h<=maxh;h++){w=2*h;mask=(1ULL<<w)-1;co.fill(0);gen(0,0,0);printf("h=%d: ",h);for(int j=0;j<=h;j++)printf("%d:%llu ",j,(unsigned long long)co[j]);puts("");fflush(stdout);}}
