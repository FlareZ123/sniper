// New finite subchecks for mass-221 E=8, without replaying older graph censuses.
// g++ -O3 -std=c++17 DirectionGap8.cpp -o check && ./check
#include <algorithm>
#include <array>
#include <cassert>
#include <iostream>
#include <map>
#include <vector>
using namespace std;
constexpr int p=17;int mod(int x){x%=p;return x<0?x+p:x;}
int power(int x,int n){int a=1;while(n--)a=mod(a*x);return a;}
void roots(){map<pair<int,int>,int> h;int masks=0;for(int z=0;z<(1<<17);++z)if(__builtin_popcount((unsigned)z)==8){++masks;int r[17];for(int t=0;t<p;++t){r[t]=1;for(int i=0;i<p;i++)if(z&(1<<i))r[t]=mod(r[t]*(t-i));}for(int a=1;a<p;a++){int o=0,s=0;for(int t=0;t<p;t++){int v=mod(a*r[t]);o+=v==1||v==16;s+=v==2||v==15;}if(o+s>=8)++h[{o,s}];}}
 assert(masks==24310);map<pair<int,int>,int> want={{{2,7},272},{{1,8},68},{{8,0},68}};assert(h==want);cout<<"root profiles: 24310 masks, 388960 scalar multiples; (2,7):272 (1,8):68 (8,0):68\n";}
void residues(){for(int b=0;b<=3;b++){int d=3-b,N=1,npass=0;for(int j=0;j<d+2;j++)N*=p;for(int n=0;n<N;n++){int a[5]={},v=n;for(int i=0;i<d+2;i++){a[i]=v%p;v/=p;}array<int,17> r{};int mass=0;for(int s=0;s<p;s++){int x=a[d+1]*power(s,8);for(int j=0;j<=d;j++)x+=a[j]*power(s,j);r[s]=mod(x);mass+=r[s];}if(mass<34||(mass-34)%p)continue;int k=(mass-34)/p;if(k>b)continue;sort(r.begin(),r.end(),greater<int>());int cost=0;for(int j=0;j<k;j++)cost+=p-r[j];if(cost>b)continue;assert(k==0);for(int j=1;j<=d;j++)assert(a[j]==0);++npass;}assert(npass==9);cout<<"residue b="<<b<<": "<<N<<" polynomials, 9 survivors, all invariant and no negative corrections\n";}}
using Pt=pair<int,int>;
const vector<Pt> P={{2,1},{3,6},{4,4},{8,0},{16,9},{16,10},{1,8},{1,7},{0,8},{0,9},{5,3},{6,2},{7,12},{9,0},{10,5},{11,15},{12,14},{13,13},{14,11},{15,16}};
const vector<Pt> N={{16,8},{0,0},{1,9}};
int form(Pt x,int s){return s==17?x.first:mod(x.second-s*x.first);}
using V=vector<pair<int,int>>;
V choices(int lam,const array<int,17>&c,const array<int,17>&n){V out;for(int a=0;a<p;a++){int sum=0,eligible=0;for(int i=0;i<p;i++){int r=mod(a+lam*c[i]);sum+=r;eligible+=n[i]&&r-p>=-n[i];}if(sum>=34&&(sum-34)%p==0&&(sum-34)/p<=eligible)out.emplace_back(a,(sum-34)/p);}return out;}
void signed_shape(){assert(P.size()==20&&N.size()==3);for(Pt q:P){assert(count(P.begin(),P.end(),q)==1&&count(N.begin(),N.end(),q)==0);assert(count(P.begin(),P.end(),Pt{mod(-q.first),mod(-q.second)})==1);}int m8=0;bool nz10=false;for(Pt q:P)m8+=power(form(q,3),8);for(Pt q:N)m8-=power(form(q,3),8);assert(mod(m8)==2);for(int j=0;j<=10;j++){int s=0;for(Pt q:P)s+=power(q.first,j)*power(q.second,10-j);for(Pt q:N)s-=power(q.first,j)*power(q.second,10-j);nz10|=mod(s)!=0;}assert(nz10);int special=0;for(int s=0;s<18;s++){array<int,17> c{},n{};for(Pt q:P)c[form(q,s)]++;for(Pt q:N){int r=form(q,s);c[r]--;n[r]++;}bool bal=all_of(c.begin(),c.end(),[](int x){return x==1;});bool want=s==0||s==1||s==2||s==4||s==6||s==7||s==8||s==17;assert(bal==want);V plus=choices(1,c,n),minus=choices(16,c,n);if(plus==V{{1,0}}){}else{assert((plus==V{{0,2},{1,0}}));++special;for(int i=0;i<p;i++)if(c[i]<0)assert(c[i]==-1&&n[i]==1);assert(count(c.begin(),c.end(),-1)==3);}if(s==16){assert((minus==V{{1,0}}));assert(choices(8,c,n).empty()&&choices(9,c,n).empty());assert(count(c.begin(),c.end(),8)==2);for(int x:c)assert(x==-1||x==0||x==1||x==8);}else{assert((minus==V{{3,0}}));for(int x:c)assert(x>=-1&&x<=3);}}
 assert(special==9);cout<<"signed shape: eight balanced directions, m8=2, nonzero m10, nine plus-special directions, minus unique exceptional direction 16, half-scale both excluded\n";}
int main(){roots();residues();signed_shape();}
