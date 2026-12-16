#include <algorithm>
#include <cstdint>
#include <iostream>
#include <vector>
#include <cstdlib>
using namespace std;
using Mask=uint32_t;
int n,a,b; Mask all,A,B; Mask g[24],ng[24]; vector<int8_t> memo; vector<uint32_t> seen; uint32_t stamp=0;
uint64_t total=0,mixedBetter=0,tightGap=0,exceptional=0;
int pc(Mask x){return __builtin_popcount(x);}int low(Mask x){return __builtin_ctz(x);}
bool matching(Mask mask){if(!mask)return true;if(seen[mask]==stamp)return memo[mask];seen[mask]=stamp;int v=low(mask);Mask rest=mask^(1u<<v);for(Mask m=ng[v]&rest;m;m&=m-1){int w=low(m);if(matching(rest^(1u<<w))){memo[mask]=1;return true;}}memo[mask]=0;return false;}
bool allowed(Mask D,Mask U){for(int v=0;v<n;v++){ng[v]=all&~(g[v]|(1u<<v));if(D>>v&1)ng[v]&=~D;else if(U>>v&1)ng[v]&=D;else ng[v]&=~U;}++stamp;if(stamp==0){fill(seen.begin(),seen.end(),0);stamp=1;}if(n%2){for(int v=0;v<n;v++)if(!(U>>v&1)&&matching(all^(1u<<v)))return true;return false;}return matching(all);}
bool connected(){Mask reach=1;while(true){Mask next=reach;for(Mask m=reach;m;m&=m-1)next|=g[low(m)];if(next==reach)return reach==all;reach=next;}}
struct Cover {Mask D,U;};
vector<vector<Cover>> covers;
bool cross_missing(Mask QA,Mask QB){for(Mask m=QA;m;m&=m-1)if(QB&~g[low(m)])return true;return false;}
void fail(const char* msg){cerr<<"FAIL "<<msg<<" n="<<n<<" a="<<a<<" rows:";for(int i=0;i<a;i++)cerr<<' '<<(g[i]>>a);cerr<<endl;exit(1);}
void verify(){if(!connected())return;int missing=a*b;for(int i=0;i<a;i++)missing-=pc(g[i]);if(n%2==0&&a%2&&missing==0)return; // exactly the infeasible complete odd-odd case
 ++total;int k=(2*n+4)/7;int opt=n,side=n,actual=n;
 covers.assign(k+2,{});
 for(Mask D=1;D<=all;D++){int s=pc(D);if(s>k+1)continue;Mask cov=D;bool independent=true;for(Mask m=D;m;m&=m-1){Mask nbr=g[low(m)];if(nbr&D){independent=false;break;}cov|=nbr;}if(!independent)continue;Mask U=all^cov;if(pc(U)>s)continue;covers[s].push_back({D,U});opt=min(opt,s);if(!(D&A)||!(D&B))side=min(side,s);}
 if(side>k)fail("one-side partial bound");
 if(opt>side)fail("partial ordering");
 if(side>opt)++mixedBetter;
 bool sideok=false;for(auto [D,U]:covers[side])if((!(D&A)||!(D&B))&&allowed(D,U)){sideok=true;break;}if(!sideok)fail("one-side completion");
 for(int s=opt;s<=side;s++){for(auto [D,U]:covers[s])if(allowed(D,U)){actual=s;break;}if(actual!=n)break;}
 if(actual>side)fail("matching optimum exceeds one-side optimum");
 int pred=opt;
 if(n%2==0){if(a%2&&missing==1){pred=min((a+1)/2,(b+1)/2);++exceptional;if(opt!=2)fail("exceptional partial minimum");}
 else {bool good=false;for(auto [D,U]:covers[opt]){Mask Q=all^(D|U);if(!(D&A)||!(D&B)||pc(U)<opt||pc(Q&A)%2==0||pc(Q&B)%2==0||cross_missing(Q&A,Q&B)){good=true;break;}}
 if(!good){pred=opt+1;++tightGap;}}
 }
 if(actual!=pred)fail("classification");
}
void rows(int i,int lower){if(i==a){verify();return;}for(int row=lower;row<(1<<b);row++){g[i]=Mask(row)<<a;for(int j=0;j<b;j++){if(row>>j&1)g[a+j]|=1u<<i;else g[a+j]&=~(1u<<i);}rows(i+1,row);}}
void reset(int N,int aa){n=N;a=aa;b=n-a;all=(1u<<n)-1;A=(1u<<a)-1;B=all^A;memo.assign(1u<<n,0);seen.assign(1u<<n,0);stamp=0;fill(g,g+n,0);total=mixedBetter=tightGap=exceptional=0;}
void report(){cout<<"n="<<n<<" a="<<a<<" connected feasible="<<total<<" mixed improvement="<<mixedBetter<<" tight gap="<<tightGap<<" dense exception="<<exceptional<<endl;}
int main(int argc,char**argv){int maxn=argc>1?atoi(argv[1]):10;for(int N=3;N<=maxn;N++)for(int aa=1;aa<=N/2;aa++){reset(N,aa);rows(0,1);report();}
 // Deterministic dense exceptional family and tight two-leaf family.
 // These are diagnostics, not premises.
 for(int m=3;m<=9;m+=2){reset(2*m,m);for(int i=0;i<a;i++)g[i]=B;for(int i=a;i<n;i++)g[i]=A;g[0]&=~(1u<<a);g[a]&=~1u;verify();report();reset(2*m+4,m+2);for(int i=0;i<a-1;i++)g[i]=B&~(1u<<(n-1));for(int i=a;i<n-1;i++)g[i]=A&~(1u<<(a-1));g[0]&=~(1u<<a);g[a]&=~1u;g[a-1]=1u<<(a+1);g[a+1]|=1u<<(a-1);g[n-1]=1u<<1;g[1]|=1u<<(n-1);verify();report();}
}
