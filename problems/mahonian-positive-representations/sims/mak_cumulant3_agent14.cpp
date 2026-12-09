#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <fstream>
#include <iostream>
#include <numeric>
#include <vector>
using namespace std;
using I=int64_t;
const int K=64,N=51,L=30240,NS=8;
const int fact[8]={1,1,2,6,24,120,720,5040};
struct Schema{int len,mask,left,right,start;};
const Schema groups[]={{3,3,1,0,0},{3,3,0,1,6},{3,3,0,0,12},{3,0,1,1,18},{3,1,1,0,24},{3,2,1,0,30},{3,2,0,1,36},{3,1,0,1,42},{2,0,1,1,48},{3,1,0,0,50},{3,2,0,0,56},{2,1,0,0,62}};
struct Set {int bits,len;array<int,3> idx{};vector<pair<int,int>> allowed;vector<unsigned char> types;};
int typ(int a,int b,int c){int r=(a>b)+(a>c),s=(b>a)+(b>c);return 2*r+s-(s>r);}
int pop(int x){return __builtin_popcount((unsigned)x);}
I choose(int n,int k){if(k<0||n<k||n<0)return 0;I z=1;for(int j=1;j<=k;++j)z=z*(n-j+1)/j;return z;}
I place(int n,int r,int f){if(n<r)return 0;if(f==0)return n==r;return choose(n-r+f-1,f-1);}
size_t idx(int i,int j,int k){return ((size_t)i*K+j)*K+k;}
vector<Set> sets(int r,int len,const vector<array<int,7>>&perms){
vector<Set> out;
for(int mask=0;mask<(1<<r);++mask){if(pop(mask)!=len)continue;Set z;z.bits=mask;z.len=len;int k=0;for(int i=0;i<r;++i)if(mask>>i&1)z.idx[k++]=i;
for(auto&s:groups){if(s.len!=len)continue;int f=0;bool ok=true;if(s.left){if(z.idx[0]!=0)continue;f|=1;}if(s.right){if(z.idx[len-1]!=r-1)continue;f|=1<<r;}for(int i=0;i<len-1;++i)if(s.mask>>i&1){if(z.idx[i+1]!=z.idx[i]+1){ok=false;break;}f|=1<<z.idx[i+1];}if(ok)z.allowed.push_back({s.start,f});}
if(z.allowed.empty())continue;for(auto&p:perms){int a=p[z.idx[0]],b=p[z.idx[1]];z.types.push_back(len==2?a>b:typ(a,b,p[z.idx[2]]));}out.push_back(move(z));}return out;}
// All connected triples of position occurrences. Store the integer-scaled
// cumulant tensor in exact (r,number of free positional gaps) bins.
int main(int argc,char**argv){
string file=argc>1?argv[1]:"cumulants3.bin";vector<vector<I>> raw(NS,vector<I>((size_t)K*K*K));I merges=0,tuples=0,counts=0;
for(int r=2;r<=7;++r){vector<array<int,7>> perms;array<int,7> p{};iota(p.begin(),p.end(),0);do{perms.push_back(p);}while(next_permutation(p.begin(),p.begin()+r));assert(perms.size()==(size_t)fact[r]);auto S2=sets(r,2,perms),S3=sets(r,3,perms);vector<vector<I>> agg(r+2,vector<I>((size_t)K*K*K));
for(int la=2;la<=3;++la)for(int lb=2;lb<=3;++lb)for(int lc=2;lc<=3;++lc){if(r<max({la,lb,lc})||r>la+lb+lc-2)continue;auto&A=la==2?S2:S3;auto&B=lb==2?S2:S3;auto&C=lc==2?S2:S3;int da=fact[la],db=fact[lb],dc=fact[lc];
for(auto&a:A)for(auto&b:B)for(auto&c:C){
if((a.bits|b.bits|c.bits)!=((1<<r)-1))continue;if((bool(a.bits&b.bits)+bool(a.bits&c.bits)+bool(b.bits&c.bits))<2)continue;++merges;
int joint[6][6][6]{},ab[6][6]{},ac[6][6]{},bc[6][6]{};
for(int l=0;l<fact[r];++l){int i=a.types[l],j=b.types[l],k=c.types[l];++joint[i][j][k];++ab[i][j];++ac[i][k];++bc[j][k];}
I cum[6][6][6]{};bool any=false;
for(int i=0;i<da;++i)for(int j=0;j<db;++j)for(int k=0;k<dc;++k){assert(L%fact[r]==0&&L%(fact[r]*dc)==0&&L%(fact[r]*db)==0&&L%(fact[r]*da)==0&&L%(da*db*dc)==0);
I x=joint[i][j][k]*(L/fact[r])-ab[i][j]*(L/(fact[r]*dc))-ac[i][k]*(L/(fact[r]*db))-bc[j][k]*(L/(fact[r]*da))+2*(L/(da*db*dc));cum[i][j][k]=x;any|=x!=0;}if(!any)continue;
for(auto [ia,fa]:a.allowed)for(auto [ib,fb]:b.allowed)for(auto [ic,fc]:c.allowed){int f=r+1-pop(fa|fb|fc);auto&v=agg[f];++tuples;for(int i=0;i<da;++i)for(int j=0;j<db;++j)for(int k=0;k<dc;++k)v[idx(ia+i,ib+j,ic+k)]+=cum[i][j][k];}}
}
for(int n=4;n<4+NS;++n)for(int f=0;f<=r+1;++f){I t=place(n,r,f);if(!t)continue;auto&v=raw[n-4];auto&a=agg[f];for(size_t i=0;i<v.size();++i)v[i]+=t*a[i];}cerr<<"r "<<r<<" merges "<<merges<<" schema triples "<<tuples<<endl;
}
// Literal narrow basis and M, as in mak_moments_agent14.py.
vector<pair<int,int>> C[N];for(int i=0;i<50;++i)C[i].push_back({i,1});for(int j=0;j<6;++j){C[12+j].push_back({j,-1});C[12+j].push_back({6+j,-1});}C[50]={{55,1},{54,1},{57,1},{63,1}};
ofstream out(file,ios::binary);assert(out);
for(int n=0;n<NS;++n){auto&r=raw[n];vector<I> t((size_t)N*N*N);for(int i=0;i<N;++i)for(int j=0;j<N;++j)for(int k=0;k<N;++k){I x=0;for(auto [a,sa]:C[i])for(auto [b,sb]:C[j])for(auto [c,sc]:C[k])x+=sa*sb*sc*r[idx(a,b,c)];t[((size_t)i*N+j)*N+k]=x;}
for(int i=0;i<N;++i)for(int j=0;j<N;++j)for(int k=0;k<N;++k){I x=t[((size_t)i*N+j)*N+k];assert(x==t[((size_t)j*N+i)*N+k]&&x==t[((size_t)i*N+k)*N+j]);}assert(t.back()==0);out.write((char*)t.data(),sizeof(I)*t.size());cerr<<"n "<<n+4<<" symmetric, MAK third cumulant zero"<<endl;}
}
