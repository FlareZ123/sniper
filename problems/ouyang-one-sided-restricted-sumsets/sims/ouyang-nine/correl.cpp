#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <fstream>
#include <iostream>
#include <map>
#include <set>
#include <tuple>
#include <vector>
using namespace std;
using U=uint32_t;
struct Case{int m,c;array<int,9>B; bool operator<(const Case& o)const{return tie(m,c,B)<tie(o.m,o.c,o.B);} };
struct Key{int p,s; vector<int>D; bool operator<(const Key&o)const{return tie(p,s,D)<tie(o.p,o.s,o.D);} };
map<Key,set<Case>> cases;
int p,s,R,K,J; vector<int>D,nei,out,sel; vector<Case> tests; bool inD[256],mark[256]; U bad[32]; long long nodes,leaves,corrok,maskchecks; long long tnodes,tleaves,tcorrok,tmaskchecks; int mod(int a){a%=p;return a<0?a+p:a;}int cls(int d){d=abs(d);return min(d,p-d);}
bool np(int p,int D,int tmax){int sum=0;for(int t=1;t<=tmax;t++){sum+=min(p,1+((t-1)/7)*(D-1));if(sum>t*t)return false;}return true;}
void testleaf(){
 leaves++;int counts[128]={};for(int i=0;i<s;i++)for(int j=0;j<i;j++)counts[cls(sel[i]-sel[j])]++;
 for(int d:D)if(counts[d]<s-7)return;
 corrok++;fill(mark,mark+p,false);for(int x:sel)mark[x]=1;
 // X is C if c=s, otherwise its complement. For a fixed C, rows' bad masks must be pairwise disjoint.
 for(auto &t:tests){maskchecks++;int zero=0;bool masks[512]={};for(int a=0;a<p;a++){int w=0;for(int i=0;i<9;i++)if(mark[mod(a+t.B[i])]==(t.c==s))w|=1<<i;if(w)masks[w]=true;else zero++;}
   if(zero>=t.m){cerr<<"COUNTEREXAMPLE zero\n";abort();}int need=t.m-zero;if(need>9)continue;
   int minweight=10;for(int w=1;w<512;w++)if(masks[w])minweight=min(minweight,__builtin_popcount((U)w));if(need*minweight>9)continue;
   int dp[512];fill(dp,dp+512,-100);dp[0]=0;for(int w=1;w<512;w++)if(masks[w]){int z=511^w;for(int u=z;;u=(u-1)&z){dp[u|w]=max(dp[u|w],dp[u]+1);if(u==0)break;}}
   int optimum=*max_element(dp,dp+512);if(optimum>=need){cerr<<"COUNTEREXAMPLE p="<<p<<" m="<<t.m<<" c="<<t.c<<" B";for(int b:t.B)cerr<<' '<<b;cerr<<" X";for(int x:sel)cerr<<' '<<x;cerr<<" zero="<<zero<<" optimum="<<optimum<<endl;abort();}
 }
}
void recout(int start,int count,int cost){nodes++;if(count==0){testleaf();return;}for(int i=start;i+(count-1)<(int)out.size();i++){int x=out[i],v=cost;for(int y:sel)if(!inD[mod(x-y)])v++;if(v>K)continue;sel.push_back(x);recout(i+1,count-1,v);sel.pop_back();}}
void recnei(U avail,U chosen,int need,int j,int cost){nodes++;if(need==0){sel={0};while(chosen){int i=__builtin_ctz(chosen);chosen&=chosen-1;sel.push_back(nei[i]);}recout(0,j,cost);return;}
 if(__builtin_popcount(avail)<need)return;
 while(avail){int i=__builtin_ctz(avail);avail&=avail-1;if(__builtin_popcount(avail)<need-1)break;int v=cost+__builtin_popcount(bad[i]&chosen);if(v+j>K)continue;recnei(avail,chosen|(1u<<i),need-1,j,v);}
}
int main(int argc,char**argv){int lo=atoi(argv[2]),hi=atoi(argv[3]),dlo=atoi(argv[4]);ifstream f(argv[1]);int d,r,span;array<int,9>B,rep;while(f>>p>>d>>r>>span){for(int &b:B)f>>b;for(int &b:rep)f>>b;if(p<lo||p>hi||d<dlo)continue;set<int>raw;for(int a:B)for(int b:B)if(a!=b)raw.insert(cls(a-b));assert(2*(int)raw.size()+1==d);vector<int> best;int scale=0;for(int k=1;k<=p/2;k++){vector<int>a;for(int v:raw)a.push_back(cls(mod(v*k)));sort(a.begin(),a.end());if(scale==0||a<best){best=a;scale=k;}}array<int,9>b=B;for(int &x:b)x=mod(x*scale);sort(b.begin(),b.end());
 for(int m=9;m+18<=p&&2*m<=p-5;m++){int c=p-m-5,s=min(c,p-c);if(!np(p,d,m)||!np(p,d,s)||p>m*span||p>m*(span-7)+14)continue;cases[{p,s,best}].insert({m,c,b});}}
 int oldp=-1,ncases=0,bcase=0;for(auto &[key,cs]:cases){p=key.p;s=key.s;D=key.D;R=D.size();K=s*(s-1)/2-R*(s-7);J=2*K/s; if(p!=oldp){if(oldp>=0)cerr<<"p="<<oldp<<" groups="<<ncases<<" B/m cases="<<bcase<<" nodes="<<tnodes<<" leaves="<<tleaves<<" corr="<<tcorrok<<" masks="<<tmaskchecks<<endl;tnodes=tleaves=tcorrok=tmaskchecks=ncases=bcase=0;oldp=p;}ncases++;bcase+=cs.size();if(K<0)continue;nodes=leaves=corrok=maskchecks=0;tests.assign(cs.begin(),cs.end());fill(inD,inD+p,false);inD[0]=1;for(int d:D)inD[d]=inD[p-d]=true;nei.clear();out.clear();for(int x=1;x<p;x++)(inD[x]?nei:out).push_back(x);
  assert(nei.size()<=24); // sorted by number of bad neighbors, highest first
  sort(nei.begin(),nei.end(),[&](int a,int b){int ca=0,cb=0;for(int x=1;x<p;x++)if(inD[x]){ca+=!inD[mod(a-x)];cb+=!inD[mod(b-x)];}return tie(ca,a)>tie(cb,b);});
  fill(bad,bad+32,0);for(int i=0;i<(int)nei.size();i++)for(int k=0;k<(int)nei.size();k++)if(!inD[mod(nei[i]-nei[k])])bad[i]|=1u<<k;
  for(int j=0;j<=J&&j<=s-1&&j<=(int)out.size();j++)if(s-1-j<=(int)nei.size())recnei((1u<<nei.size())-1,0,s-1-j,j,0);
  tnodes+=nodes;tleaves+=leaves;tcorrok+=corrok;tmaskchecks+=maskchecks;
 }
 if(oldp>=0)cerr<<"p="<<oldp<<" groups="<<ncases<<" B/m cases="<<bcase<<" nodes="<<tnodes<<" leaves="<<tleaves<<" corr="<<tcorrok<<" masks="<<tmaskchecks<<endl;
}
