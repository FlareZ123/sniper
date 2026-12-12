#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <fstream>
#include <iostream>
#include <set>
#include <vector>
using namespace std;using U=__uint128_t;
int p,m,d,D,runs,gap[8],run[8],F[10][128],cost[10],B[10];U field;long long gnodes,rnodes,words,rawok,maskchecks;long long tg,tr,tw,ta,tm;int mod(int a){a%=p;return a<0?a+p:a;}int pop(U x){return __builtin_popcountll((uint64_t)x)+__builtin_popcountll((uint64_t)(x>>64));}
U rot(U x,int b){if(!b)return x;return ((x<<b)|(x>>(p-b)))&field;}
void test(U A){words++;U R=0,shift[10];for(int i=0;i<10;i++){shift[i]=rot(A,B[i]);R|=shift[i];}int raw=pop(R);if(raw>m+16)return;rawok++;int need=raw-m-6;if(need<=0){cerr<<"RAW COUNTEREXAMPLE\n";abort();}bool masks[1024]={};for(int z=0;z<p;z++)if((R>>z)&1){int w=0;for(int i=0;i<10;i++)if((shift[i]>>z)&1)w|=1<<i;if(__builtin_popcount((unsigned)w)<=11-need)masks[w]=true;}int c=0;for(int w=1;w<1024;w++)if(masks[w])c++;if(c<need)return;maskchecks++;
 int dp[1024];fill(dp,dp+1024,-100);dp[0]=0;for(int w=1;w<1024;w++)if(masks[w]){int z=1023^w;for(int u=z;;u=(u-1)&z){dp[u|w]=max(dp[u|w],dp[u]+1);if(u==0)break;}}
 if(*max_element(dp,dp+1024)>=need){cerr<<"COUNTEREXAMPLE p="<<p<<" m="<<m<<" B";for(int b:B)cerr<<' '<<b;cerr<<" A";for(int z=0;z<p;z++)if((A>>z)&1)cerr<<' '<<z;cerr<<endl;abort();}
}
void recrun(int k,int left,int pos,U A){rnodes++;if(k==runs){assert(left==0&&pos==p);test(A);return;}int maxlen=left-(runs-k-1);int minlen=k==runs-1?maxlen:1;for(int l=minlen;l<=maxlen;l++){run[k]=l;recrun(k+1,left-l,pos+l+gap[k],A|(((U(1)<<l)-1)<<pos));}}
// Enumerate sorted gap multisets once; permute only feasible ones, with a largest gap first.
void recgap(int k,int left){gnodes++;if(k==runs){assert(left==0);vector<int> orig(gap,gap+runs),g=orig;int largest=g.back();g.pop_back();do{gap[0]=largest;for(int i=1;i<runs;i++)gap[i]=g[i-1];recrun(0,m,0,0);}while(next_permutation(g.begin(),g.end()));copy(orig.begin(),orig.end(),gap);return;}
 int maxg=min(d-1,left/(runs-k));int ming=max(k?gap[k-1]:1,left-(runs-k-1)*(d-1));for(int g=ming;g<=maxg;g++){bool ok=true;for(int i=0;i<10;i++)if(cost[i]+F[i][g]>16){ok=false;break;}if(!ok)continue;gap[k]=g;for(int i=0;i<10;i++)cost[i]+=F[i][g];recgap(k+1,left-g);for(int i=0;i<10;i++)cost[i]-=F[i][g];}}
int main(int argc,char**argv){int lo=atoi(argv[2]),hi=atoi(argv[3]),dlo=atoi(argv[4]),dhi=atoi(argv[5]),rank,c,s;ifstream f(argv[1]);int oldp=-1,ncases=0,bcase=0;while(f>>p>>D>>rank>>d>>m>>c>>s){int x;for(int i=0;i<10;i++)f>>x;for(int &b:B)f>>b;if(p<lo||p>hi||D<dlo||D>dhi)continue;
 if(p!=oldp){if(oldp>=0)cerr<<"p="<<oldp<<" m cases="<<bcase<<" gap nodes="<<tg<<" run nodes="<<tr<<" words="<<tw<<" raw survivors="<<ta<<" DP="<<tm<<endl;oldp=p;ncases=bcase=tg=tr=tw=ta=tm=0;}bcase++;assert(p<128&&d<128&&B[0]==0&&B[9]==d);bool unit=false;for(int i=1;i<10;i++)if(B[i]-B[i-1]==1)unit=true;assert(unit);field=(U(1)<<p)-1;
 for(int i=0;i<10;i++)for(int g=1;g<d;g++){set<int> z;for(int b:B){int v=b-B[i];if(1<=v&&v<=g)z.insert(v);v+=g+1;if(1<=v&&v<=g)z.insert(v);}F[i][g]=z.size();}
 gnodes=rnodes=words=rawok=maskchecks=0;for(runs=1;runs<=8&&runs<=m;runs++)if(runs<=p-m&&p-m<=runs*(d-1)){fill(cost,cost+10,0);recgap(0,p-m);}
 tg+=gnodes;tr+=rnodes;tw+=words;ta+=rawok;tm+=maskchecks;
 }
 if(oldp>=0)cerr<<"p="<<oldp<<" m cases="<<bcase<<" gap nodes="<<tg<<" run nodes="<<tr<<" words="<<tw<<" raw survivors="<<ta<<" DP="<<tm<<endl;
}
