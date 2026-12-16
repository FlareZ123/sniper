// Exhaust all compressed four-token short-edge patterns, ordinary NN5.
// Compile: g++ -O3 -std=c++17 short_nn5.cpp -o short_nn5
// Run: ./short_nn5 2 1 4 (all deficits <=2, all left margins).
#include <bits/stdc++.h>
using namespace std; using U=uint64_t;
const int r=4; int n,C[r],ne; vector<pair<int,int>> E;
vector<int> bylen[r+1]; vector<U> conflicts[64]; vector<U> allconf; U nonstarmask;
long long total[5]={},nonstar[5]={},configs[5]={}; int maxdef=2; bool found[5]; long long nconfigs=0; int mindef=5;
int pop(U x){return __builtin_popcountll(x);} bool center(int x){for(int i=0;i<r;i++)if(C[i]==x)return true;return false;}
int cap(int x,int y){int c=0;for(int i=0;i<r;i++)c+=(x<=C[i]&&C[i]<=y);return c;}
bool addok(U mask,int e){U z=mask|(U(1)<<e);for(U f:conflicts[e])if((z&f)==f)return false;return true;}
void handle(U mask,int def){assert(def>=0&&def<=maxdef);total[def]++;found[def]=true;mindef=min(mindef,def);if(mask&nonstarmask)nonstar[def]++;}
void rec(int d,int pos,int need,int def,U mask){
 if(!need){if(d==r){handle(mask,def);return;}for(int k=max(0,8-maxdef+def);k<=min(8,(int)bylen[d+1].size());k++)rec(d+1,0,k,def+8-k,mask);return;}
 auto &A=bylen[d];int end=A.size(); if(end-pos<need)return;
 int ok[64],cnt=0;for(int j=pos;j<end;j++)if(addok(mask,A[j]))ok[cnt++]=j;if(cnt<need)return;
 for(int j=0;j<=cnt-need;j++){int p=ok[j];rec(d,p+1,need-1,def,mask|(U(1)<<A[p]));}
}
void enumConflict(int x,int y,int q,U mask,U used){
 if(q>cap(x,y)){allconf.push_back(mask);return;}
 if(q==r+1)return;
 // A minimal violated chain cannot split into two separated intervals.
 // All next left endpoints are strictly above the previous left endpoint
 // and strictly below its right endpoint; all right endpoints increase.
 int a=0;for(int i=0;i<ne;i++)if((mask>>i)&1)a=max(a,E[i].first);
 for(int j=0;j<ne;j++){auto [c,d]=E[j];if(c<=a||c>=y||d<=y)continue;if((used>>c)&1 || (used>>d)&1)continue;enumConflict(x,d,q+1,mask|(U(1)<<j),used|(U(1)<<c)|(U(1)<<d));}
}
void solve(){
 nconfigs++;ne=0;E.clear();for(int d=1;d<=r;d++)bylen[d].clear();nonstarmask=0;
 for(int d=1;d<=r;d++)for(int x=1;x+d<=n;x++)if(cap(x,x+d)){E.push_back({x,x+d});bylen[d].push_back(ne);if(!center(x)&&!center(x+d))nonstarmask|=U(1)<<ne;ne++;}
 assert(ne<=64&&n<64);int maxshort=0;for(int d=1;d<=r;d++)maxshort+=min(8,(int)bylen[d].size());if(maxshort<32-maxdef)return;
 allconf.clear();for(int i=0;i<ne;i++)conflicts[i].clear();for(int i=0;i<ne;i++){auto [x,y]=E[i];enumConflict(x,y,1,U(1)<<i,(U(1)<<x)|(U(1)<<y));}
 sort(allconf.begin(),allconf.end());allconf.erase(unique(allconf.begin(),allconf.end()),allconf.end());
 for(U f:allconf)for(int i=0;i<ne;i++)if((f>>i)&1)conflicts[i].push_back(f);
 fill(found,found+5,false);mindef=5;for(int k=max(0,8-maxdef);k<=min(8,(int)bylen[1].size());k++)rec(1,0,k,8-k,0);
 for(int d=0;d<=maxdef;d++)configs[d]+=found[d];
 if(mindef<=maxdef){cout<<C[0]-1;for(int i=1;i<r;i++)cout<<","<<C[i]-C[i-1];cout<<","<<n-C[r-1]<<","<<mindef<<"\n";}
}
void gen(int i){if(i==r){for(int m=0;m<=r;m++){n=C[r-1]+m;solve();}return;}
 for(int g=1;g<=2*r+1;g++){C[i]=C[i-1]+g;gen(i+1);}}
int main(int argc,char**argv){if(argc>1)maxdef=atoi(argv[1]);assert(0<=maxdef&&maxdef<=4);int lo=argc>2?atoi(argv[2]):1,hi=argc>3?atoi(argv[3]):r;assert(1<=lo&&lo<=hi&&hi<=r);for(int m=lo;m<=hi;m++){C[0]=m+1;gen(1);cerr<<"m="<<m<<" configs="<<nconfigs;for(int s=0;s<=maxdef;s++)cerr<<" def"<<s<<"="<<total[s]<<" ns="<<nonstar[s]<<" c="<<configs[s];cerr<<"\n";} }
