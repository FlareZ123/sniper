// New exact time-profile checks for mass221, E=9.
// g++ -O3 -std=c++17 DirectionGap9.cpp -o check && ./check
#include <array>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <set>
#include <vector>
using namespace std;using U=uint32_t;
int m(int x){int a=x%17;return a<0?a+17:a;}
int pw(int x,int n){int a=1;while(n-->0)a=m(a*x);return a;}
vector<U> affine_orbits(int n){set<U> rem;for(U s=0;s<(1u<<17);s++)if(__builtin_popcount(s)==n)rem.insert(s);vector<U> out;while(!rem.empty()){U s=*rem.begin();out.push_back(s);for(int a=1;a<17;a++)for(int b=0;b<17;b++){U t=0;for(int x=0;x<17;x++)if(s&(1u<<x))t|=1u<<m(a*x+b);rem.erase(t);}}return out;}
void five_ordinary(){auto cs=affine_orbits(5);assert(cs.size()==25);uint64_t tests=0,pass=0;int maxn=0;for(U s:cs){int R[17];for(int t=0;t<17;t++){R[t]=1;for(int z=0;z<17;z++)if(s&(1u<<z))R[t]=m(R[t]*(t-z));}for(int a=0;a<17;a++)for(int b=0;b<17;b++)for(int c=0;c<17;c++)for(int d=0;d<17;d++){tests++;int n=0;for(int t=0;t<17;t++){int v=m(R[t]*m(a+t*m(b+t*m(c+t*d))));n+=v==1||v==16;}maxn=max(maxn,n);if(n>=11){pass++;cout<<"five root survivor mask="<<s<<" coefficients="<<a<<","<<b<<","<<c<<","<<d<<" n="<<n<<endl;}}}assert(tests==2088025&&maxn==8&&pass==0);cout<<"five-root cubic multiples: "<<tests<<" tested, maximum +/-1 count="<<maxn<<", >=11 survivors="<<pass<<endl;}
const array<array<int,4>,2> N={{{0,17,51,187},{0,26,61,201}}};
const array<array<int,21>,2> P={{{8,14,18,24,34,55,61,71,85,108,119,136,166,182,192,203,213,223,238,266,287},{3,9,19,25,35,51,57,84,96,116,131,140,153,180,196,202,218,234,245,260,282}}};
int proj(int p,int d,int cx,int cy){return d==17?m(p/17-cx):m(p%17-cy-d*(p/17-cx));}
int mom[2][18][16],negm[2][18][16],centers[2][2];
void initshapes(){for(int i=0;i<2;i++){int cx=0,cy=0;for(int p:N[i]){cx+=p/17;cy+=p%17;}cx=m(cx*13);cy=m(cy*13);centers[i][0]=cx;centers[i][1]=cy;for(int d=0;d<18;d++)for(int e=0;e<16;e++){int s=0,n=0;for(int p:P[i])s+=pw(proj(p,d,cx,cy),e);for(int p:N[i])n+=pw(proj(p,d,cx,cy),e);mom[i][d][e]=m(s-n);negm[i][d][e]=m(n);}for(int e=1;e<9;e++)for(int d=0;d<18;d++)assert(mom[i][d][e]==0);for(int e=9;e<16;e++){bool nz=false;for(int d=0;d<18;d++)nz|=mom[i][d][e]!=0;assert(nz);}}}
bool heavy_profile(int shape,const vector<int>&light,int r,int h){int scale=r==17?1:m(h-r);int lam[16]={};for(int e=1;e<16;e++){for(int t:light)lam[e]=m(lam[e]-pw(r==17?1:m(t-r),e));}for(int d=0;d<18;d++){int coeff[17]={};coeff[16]=m(-38);for(int e=1;e<16;e++)coeff[16-e]=m(-lam[e]*mom[shape][d][e]-pw(scale,e)*negm[shape][d][e]);int val[17];for(int t=0;t<17;t++){int a=0;for(int e=16;e>0;e--)a=m((a+coeff[e])*t);val[t]=a;}bool ok=false;for(int a=0;a<17;a++){int sum=0;for(int t=0;t<17;t++)sum+=m(val[t]+a);ok|=sum==38;}if(!ok)return false;}
 // Every scalar-surviving case has exactly the centered scaled light-shape moments.
 assert(scale);for(int e=9;e<16;e++)assert(lam[e]==pw(scale,e));
 return true;}
void check_offsets(){for(int i=0;i<2;i++)for(int d=0;d<18;d++){int c[17]={};for(int pt:P[i])c[proj(pt,d,centers[i][0],centers[i][1])]++;for(int a=0;a<17;a++){int sum=0;for(int z:c)sum+=m(z+a);assert((sum==38)==(a==1));}}cout<<"Both positive shapes: every direction has unique mass-38 offset +1"<<endl;}
void nine_signed_four(){initshapes();check_offsets();uint64_t heavyShape[2]={};uint64_t tests=0,pass=0,heavyCases=0;int maxn=0;array<uint64_t,7> stage{};for(U s=0;s<(1u<<17);s++)if(__builtin_popcount(s)==9){int R[17];for(int t=0;t<17;t++){R[t]=1;for(int z=0;z<17;z++)if(s&(1u<<z))R[t]=m(R[t]*(t-z));}for(int r=0;r<=17;r++){tests++;int cnt[17]={};int ratio[17]={};for(int t=0;t<17;t++)if(R[t]){int a=r==17?1:m(t-r);if(a){ratio[t]=m(pw(a,9)*pw(R[t],15));cnt[ratio[t]]++;}}int best=0;for(int i=1;i<17;i++)best=max(best,cnt[i]);maxn=max(maxn,best);if(best>=7){pass++;for(int h=0;h<17;h++)if(R[h]){vector<int> light;for(int t=0;t<17;t++)if(R[t]&&t!=h)light.push_back(t);assert(light.size()==7);int v=ratio[light[0]];bool ok=v;for(int t:light)ok&=ratio[t]==v;if(!ok)continue;heavyCases++;stage[0]++;int weights[7];for(int i=0;i<7;i++){int w=1;for(int j=0;j<7;j++)if(j!=i)w=m(w*(light[i]-light[j]));weights[i]=pw(w,15);}for(int e=10;e<=15;e++){bool good=true; // Lagrange moment tests for interpolation degree <= e-9 on 7 values
 for(int j=0;j<6-(e-9);j++){int z=0;for(int i=0;i<7;i++){int t=light[i],a=r==17?1:m(t-r);z=m(z+pw(t,j)*weights[i]*pw(a,e)*pw(R[t],15));}good&=z==0;}if(!good)break;stage[e-9]++;if(e==15)for(int shape=0;shape<2;shape++)if(heavy_profile(shape,light,r,h)){heavyShape[shape]++;}}
 }}}}cout<<"nine-root affine ninth-power ratios: "<<tests<<" tested, maximum agreement="<<maxn<<", >=7 profiles="<<pass<<", heavy cases="<<heavyCases<<endl;for(int e=9;e<=15;e++)cout<<"survive degrees 9.."<<e<<": "<<stage[e-9]<<endl;assert(heavyShape[0]==272&&heavyShape[1]==272);cout<<"Heavy line residue survivors shape A="<<heavyShape[0]<<" C="<<heavyShape[1]<<"; all have light-shape scaled moments, nonzero scale; Radon contradiction"<<endl;}
int main(){five_ordinary();nine_signed_four();}
