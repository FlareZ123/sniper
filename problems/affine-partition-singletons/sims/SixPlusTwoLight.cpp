// Exact capacity census for the sextic exception plus two genuine extras, all 12 forms.
#include <bits/stdc++.h>
#include <omp.h>
using namespace std;using U=uint32_t;using W=uint64_t;constexpr U ALL=(1u<<17)-1;int mod(int a){a%=17;return a<0?a+17:a;}int iv[17],bc[18][18];
const int S0[6]={0,1,17,18,145,179};
const int SL[18][6]={ {},{}, {0,2,16,1,10,8},{}, {3,15,13,8,4,7},{7,6,10,9,5,11},{14,1,3,7,13,8},{16,9,0,10,12,14},{11,8,6,3,12,2},{2,5,14,0,6,13},{8,15,9,16,11,13},{5,1,11,7,0,12},{15,16,1,2,14,3},{12,0,5,10,1,4},{},{9,7,8,6,0,15},{},{} };
const U D=49140,GENUINE=178013;int ds[12],pr[12][289],shift[11][17],scale[11],tab[17][17];
U rot(U u,int a){return ((u<<a)|(u>>(17-a)))&ALL;}
struct Cap{array<U,9>a={ALL,0,0,0,0,0,0,0,0};void add(int t){U b=1u<<t;int k=1;while(k<9&&(a[k]&b))k++;assert(k<9);a[k]|=b;}void take(int t){U b=1u<<t;int k=8;while(k>=0&&!(a[k]&b))k--;assert(k>=0);a[k]^=b;}};
struct Solver{array<Cap,11>initial;int need[17];W nodes=0,sols=0;array<int,25>pts;int np=0;int t,p,q;
 Solver(const array<array<int,17>,12>&base,int t,int p,int q):t(t),p(p),q(q){auto C=base;for(int j=0;j<12;j++){C[j][pr[j][p]]++;C[j][pr[j][q]]++;}copy(C[0].begin(),C[0].end(),need);for(int j=0;j<11;j++)for(int u=0;u<17;u++)for(int k=1;k<C[j+1][u];k++)initial[j].add(mod(scale[j]*u));}
 void rec(U rows,const array<Cap,11>&cap){nodes++;if(!rows){for(auto&c:cap)for(U a:c.a)assert(!a);assert(np==25);sols++;
 #pragma omp critical
 {cout<<"SOL time "<<t<<" extras "<<p<<","<<q<<" pts";for(int v:pts)cout<<" "<<v;cout<<endl;}return;}int best=INT_MAX,u0=-1;U mb=0;for(U r=rows;r;r&=r-1){int u=__builtin_ctz(r);U a=ALL;for(int j=0;j<11;j++)a&=rot(cap[j].a[0],17-shift[j][u]);int n=__builtin_popcount(a);if(n<need[u])return;if(bc[n][need[u]]<best){best=bc[n][need[u]];u0=u;mb=a;}}assert(u0>=0);choose(rows^(1u<<u0),u0,need[u0],mb,cap);}
 void choose(U rows,int u,int k,U a,const array<Cap,11>&cap){if(!k){rec(rows,cap);return;}for(U b=a;b;b&=b-1){if(__builtin_popcount(b)<k)break;int v=__builtin_ctz(b);auto z=cap;for(int j=0;j<11;j++){int w=v+shift[j][u];if(w>=17)w-=17;z[j].take(w);}pts[np++]=tab[u][v];choose(rows,u,k-1,b&(b-1),z);np--;}}
};
int main(int argc,char**argv){for(int a=1;a<17;a++)for(int b=1;b<17;b++)if(a*b%17==1)iv[a]=b;for(int i=0;i<18;i++)for(int j=0;j<=i;j++)bc[i][j]=(j==0?1:bc[i-1][j-1]+bc[i-1][j]);int n=0;for(int d=0;d<18;d++)if(D>>d&1)ds[n++]=d;assert(n==12&&ds[11]<17);for(int j=0;j<12;j++)for(int p=0;p<289;p++)pr[j][p]=mod(p/17+ds[j]*(p%17));for(int p=0;p<289;p++)tab[pr[0][p]][pr[1][p]]=p;for(int j=0;j<11;j++){int A=pr[j+1][tab[1][0]],B=pr[j+1][tab[0][1]];assert(B);scale[j]=iv[B];for(int u=0;u<17;u++)shift[j][u]=mod(u*A*iv[B]);}
 vector<int>times;for(int t=0;t<18;t++)if(!(GENUINE>>t&1))times.push_back(t);assert(times.size()==6);int lo=argc>1?atoi(argv[1]):0,hi=argc>2?atoi(argv[2]):6;W allnodes=0,allsols=0,allcases=0;for(int k=lo;k<hi;k++){int t=times[k],A=t==17?0:1,B=t==17?1:t;array<array<int,17>,12>base;for(int j=0;j<12;j++){base[j].fill(1);for(int i=0;i<6;i++)base[j][mod(A*pr[j][S0[i]]+B*SL[ds[j]][i])]++;}W nodes=0,sols=0,cases=0;double start=omp_get_wtime();
 #pragma omp parallel for schedule(dynamic,1) reduction(+:nodes,sols,cases)
 for(int p=0;p<289;p++)for(int q=p;q<289;q++){Solver s(base,t,p,q);s.rec(ALL,s.initial);nodes+=s.nodes;sols+=s.sols;cases++;}
 cout<<"TIME "<<t<<" cases "<<cases<<" nodes "<<nodes<<" sols "<<sols<<" sec "<<omp_get_wtime()-start<<endl;allnodes+=nodes;allsols+=sols;allcases+=cases;}cout<<"TOTAL cases "<<allcases<<" nodes "<<allnodes<<" sols "<<allsols<<endl;}
