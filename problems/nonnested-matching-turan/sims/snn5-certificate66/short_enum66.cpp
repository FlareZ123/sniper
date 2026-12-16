// Exhaustive radius-four short-edge classification for four prefix tokens.
// Compile: g++ -O3 -std=c++17 short_enum66.cpp -o short_enum66
// Run: ./short_enum66   (default r=4, left margin 1..4)
#include <bits/stdc++.h>
using namespace std; using U=uint64_t;
int r=4,n,C[10],target[10],id[100][100],ne; vector<pair<int,int>> E;
vector<int> bylen[10]; vector<U> conflicts[64]; vector<U> allconf;
long long total=0,allstar=0,nonstar=0,configs=0,pat[10]={},nt[10]={};
long long configsdef[10]={},dconfigs[10]={}; int def; bool found; int printlim[10]={};
int pop(U x){return __builtin_popcountll(x);} bool center(int x){for(int i=0;i<r;i++)if(C[i]==x)return true;return false;}
int cap(int x,int y){int c=0;for(int i=0;i<r;i++)c+=(x<=C[i]&&C[i]<=y);return c;}
bool addok(U mask,int e){U z=mask|(U(1)<<e);for(U f:conflicts[e])if((z&f)==f)return false;return true;}
void handle(U mask){
 total++;pat[def]++;found=true;bool ns=false;for(int i=0;i<ne;i++)if((mask>>i)&1)if(!center(E[i].first)&&!center(E[i].second)){ns=true;break;}
 if(ns){nonstar++;nt[def]++;if(printlim[def]<6){cout<<"NONSTAR def="<<def<<" n="<<n<<" C=";for(int i=0;i<r;i++)cout<<C[i]<<",";cout<<" E=";for(int i=0;i<ne;i++)if((mask>>i)&1)cout<<E[i].first<<"-"<<E[i].second<<",";cout<<"\n";printlim[def]++;}}
 else allstar++;
}
void rec(int d,int pos,int need,U mask){
 if(!need){if(d==r)handle(mask);else rec(d+1,0,target[d+1],mask);return;}
 auto &A=bylen[d];int end=A.size(); if(end-pos<need)return;
 vector<int> ok;for(int j=pos;j<end;j++)if(addok(mask,A[j]))ok.push_back(j);if((int)ok.size()<need)return;
 for(int j=0;j<=(int)ok.size()-need;j++){int p=ok[j];rec(d,p+1,need-1,mask|(U(1)<<A[p]));}
}
void enumConflict(int x,int q,vector<int>&v,int last){
 if((int)v.size()==2*q){if(cap(v[0],v.back())>=q)return;U f=0;for(int i=0;i<q;i++){int e=id[v[i]][v[i+q]];if(e<0)return;f|=U(1)<<e;}allconf.push_back(f);return;}
 int maxv=min(n,x+2*r-1);for(int y=last+1;y<=maxv-(2*q-v.size()-1);y++){v.push_back(y);enumConflict(x,q,v,y);v.pop_back();}
}
void solve(){
 configs++;ne=0;E.clear();memset(id,-1,sizeof id);for(int d=1;d<=r;d++)bylen[d].clear();
 for(int d=1;d<=r;d++)for(int x=1;x+d<=n;x++)if(cap(x,x+d)){id[x][x+d]=ne;E.push_back({x,x+d});bylen[d].push_back(ne++);}
 assert(ne<=64);if((int)bylen[1].size()<2*r-1)return;
 allconf.clear();for(int i=0;i<ne;i++)conflicts[i].clear();for(int q=2;q<=r;q++)for(int x=1;x+2*q-1<=n;x++){vector<int>v={x};enumConflict(x,q,v,x);}
 sort(allconf.begin(),allconf.end());allconf.erase(unique(allconf.begin(),allconf.end()),allconf.end());
 for(U f:allconf)for(int i=0;i<ne;i++)if((f>>i)&1)conflicts[i].push_back(f);
 for(def=0;def<=r;def++){
  bool poss=true;for(int d=1;d<=r;d++){target[d]=2*r-(d==def);if((int)bylen[d].size()<target[d])poss=false;}if(!poss)continue;
  dconfigs[def]++;found=false;rec(1,0,target[1],0);configsdef[def]+=found;
 }
}
void gen(int i){if(i==r){for(int m=0;m<=r;m++){n=C[r-1]+m;solve();}return;}
 for(int g=1;g<=2*r+1;g++){C[i]=C[i-1]+g;gen(i+1);}}
int main(int argc,char**argv){if(argc>1)r=atoi(argv[1]);assert(r==4);int lo=argc>2?atoi(argv[2]):1,hi=argc>3?atoi(argv[3]):r;for(int m=lo;m<=hi;m++){C[0]=m+1;gen(1);cerr<<"m="<<m<<" total="<<total<<" nonstar="<<nonstar<<" configs="<<configs<<"\n";}for(int d=0;d<=r;d++)cout<<"def "<<d<<" patterns="<<pat[d]<<" nonstar="<<nt[d]<<" configs="<<configsdef[d]<<" / "<<dconfigs[d]<<"\n";}
