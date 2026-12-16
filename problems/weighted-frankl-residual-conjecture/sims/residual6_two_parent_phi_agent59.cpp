#include <algorithm>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <map>
#include <tuple>
#include <vector>
using namespace std;using W=uint64_t;int pc(W x){return __builtin_popcountll(x);}int sb(W x){return __builtin_ctzll(x);}
// parent labels 0,1 if present, free roots thereafter, children grouped.
struct Case{int k,nroots;vector<int> counts,par,childpar;W M=1,allowed=0;vector<int> child;};
Case build(vector<int> t,vector<int> u){Case c;c.k=t.size();c.counts=t;c.nroots=6;for(int z:t)c.nroots-=z;int n=0;for(int v:u){if(v)c.par.push_back(n++);else c.par.push_back(-1);}assert(n<=c.nroots);for(int i=0;i<c.nroots;i++)c.M|=W(1)<<(1<<i);n=c.nroots;for(int j=0;j<c.k;j++)for(int s=0;s<t[j];s++){c.child.push_back(n);c.childpar.push_back(c.par[j]);if(u[j])c.M|=W(1)<<((1<<n)|(1<<c.par[j]));n++;}assert(n==6);for(int x=0;x<64;x++){bool ok=true;for(int j=0;j<(int)c.child.size();j++)if((x>>c.child[j]&1)&&(c.childpar[j]<0||!(x>>c.childpar[j]&1)))ok=false;if(ok)c.allowed|=W(1)<<x;}return c;}
int minscore(const Case&c,int mask){int coef[64];vector<int> neg;int d=pc(mask);for(int x=0;x<64;x++){coef[x]=d-2*pc(mask&x);if(coef[x]<0&&(c.allowed>>x&1))neg.push_back(x);}if(neg.size()>23){cerr<<"NEG "<<neg.size()<<"\n";exit(1);}vector<W> cls(W(1)<<neg.size());int best=1000000;for(W s=0;s<cls.size();s++){if(s){W bit=s&-s;int x=neg[sb(bit)];W old=cls[s^bit],v=old|(W(1)<<x);for(W m=old;m;m&=m-1)v|=W(1)<<(x&sb(m));cls[s]=v;}int z=0;for(W m=cls[s]|c.M;m;m&=m-1)z+=coef[sb(m)];best=min(best,z);}return best;}
int main(){int states=0,best=1000000;for(int j=1;j<=6;j++)for(int a=0;a<=j;a++)for(int pm=0;pm<4;pm++){if(pc(pm)>6-j)continue;auto c=build({a,j-a},{pm&1,(pm>>1)&1});int mask=63;for(int r:c.par)if(r>=0)mask^=1<<r;int v=minscore(c,mask);assert(v>=0);best=min(best,v);++states;}cout<<"states="<<states<<" min="<<best<<"\n";}
