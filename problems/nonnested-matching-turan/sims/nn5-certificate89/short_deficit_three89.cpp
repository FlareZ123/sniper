// Agent 89: deficit-three short-edge lemma for ordinary NN5.
// Extends Agent 66's exact radius-four enumeration.
// Compile with assertions enabled: g++ -O3 -std=c++17 short_deficit_three89.cpp -o short89
#include <bits/stdc++.h>
using namespace std; using U=uint64_t;
const int r=4; int n,C[r],ne; vector<pair<int,int>> E;
vector<int> bylen[r+1]; vector<U> conflicts[64]; vector<U> allconf; U nonstarmask;
long long total[5]={},nonstar[5]={},configs[5]={}; int maxdef=3; bool found[5]; long long nconfigs=0; int mindef=5;
int pop(U x){return __builtin_popcountll(x);} bool center(int x){for(int i=0;i<r;i++)if(C[i]==x)return true;return false;}
int cap(int x,int y){int c=0;for(int i=0;i<r;i++)c+=(x<=C[i]&&C[i]<=y);return c;}
bool addok(U mask,int e){U z=mask|(U(1)<<e);for(U f:conflicts[e])if((z&f)==f)return false;return true;}
long long fullhist[5]={};
void handle(U mask,int def){
 assert(def>=0&&def<=maxdef);total[def]++;found[def]=true;mindef=min(mindef,def);
 if(!(mask&nonstarmask))return;
 nonstar[def]++;assert(def==3);
 int degree[4]={};
 for(int j=0;j<ne;j++)if(mask>>j&1){auto [x,y]=E[j];for(int i=0;i<4;i++)degree[i]+=(x==C[i]||y==C[i]);}
 int full=0;for(int d:degree){assert(d<=8);full+=(d==8);}
 assert(full>=2);fullhist[full]++;
}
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

}
void gen(int i){if(i==r){for(int m=0;m<=r;m++){n=C[r-1]+m;solve();}return;}
 for(int g=1;g<=2*r+1;g++){C[i]=C[i-1]+g;gen(i+1);}}
int main(){
 #ifdef NDEBUG
 #error Assertions are part of the proof checker and must remain enabled.
 #endif
 for(int m=1;m<=r;m++){C[0]=m+1;gen(1);}
 assert(nconfigs==14580);
 const long long expected[4]={125,4550,80205,930028};
 const long long expectedconfigs[4]={125,675,1830,3680};
 for(int d=0;d<=3;d++){
  assert(total[d]==expected[d]&&configs[d]==expectedconfigs[d]);
  assert(nonstar[d]==(d==3?17828:0));
  cout<<"deficit "<<d<<": "<<configs[d]<<" configurations; "<<total[d]<<" patterns; "<<nonstar[d]<<" non-token patterns\n";
 }
 assert(fullhist[2]==1216&&fullhist[3]==16612&&fullhist[4]==0);
 cout<<"PASS 14580 configurations; all 17828 non-token patterns have at least two full token stars\n";
}
