#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <fstream>
#include <iostream>
#include <set>
#include <string>
#include <unordered_set>
#include <vector>
using namespace std;
using Map=vector<int>;using U=uint64_t;
int sig(int d){return d/3*3+(d+1)%3;} // (d+1)%3 is local slot
Map base(){return {3,5,4,0,2,1};}
struct Faces{vector<vector<int>> darts;vector<int> id;vector<U> adj;};
Faces faces(const Map&a){int n=a.size();Faces f;f.id.assign(n,-1);for(int d=0;d<n;d++)if(f.id[d]<0){int k=f.darts.size();vector<int> b;int x=d;do{assert(f.id[x]<0);f.id[x]=k;b.push_back(x);x=sig(a[x]);}while(x!=d);f.darts.push_back(b);}int k=f.darts.size();assert(k==n/6+2&&k<63);f.adj.assign(k,0);for(int d=0;d<n;d++){int x=f.id[d],y=f.id[a[d]];assert(x!=y);f.adj[x]|=U(1)<<y;}return f;}
bool con(U x,const vector<U>&a){assert(x);U done=0,todo=x&(-x);while(todo){U bit=todo&(-todo);todo^=bit;int i=__builtin_ctzll(bit);done|=bit;todo|=a[i]&x&~done;}return done==x;}
int cycles(const Faces&f,int cap,vector<int>*edgeCounts=nullptr,const Map*a=nullptr){int k=f.adj.size();U full=(U(1)<<k)-1;int c=0;if(edgeCounts){assert(a);edgeCounts->assign(a->size(),0);}for(U s=1;s<full;s+=2){if(!con(s,f.adj)||!con(full^s,f.adj))continue;c++;if(c>cap)return c;if(edgeCounts){for(int d=0;d<(int)a->size();d++)if(((s>>f.id[d])^(s>>f.id[(*a)[d]]))&1)(*edgeCounts)[d]++;}}return c;}
void paird(Map&a,int x,int y){a[x]=y;a[y]=x;}
Map ear(const Map&a,int d,int f){Map b=a;int n=a.size(),e=a[d],g=a[f];b.resize(n+6,-1);int x=n,z=n+1,y=n+2,u=n+3,w=n+4,v=n+5;paird(b,d,x);paird(b,z,w);if(d==f){paird(b,y,u);paird(b,v,e);}else{assert(d!=g&&e!=f);paird(b,y,e);paird(b,f,u);paird(b,v,g);}return b;}
string canon(const Map&a){int n=a.size();assert(n<256);string best;vector<int> label(n),inv(n);for(int r=0;r<n;r++){fill(label.begin(),label.end(),-1);int sz=0;auto add=[&](int d){assert(label[d]<0);for(int i=0;i<3;i++){label[d]=sz;inv[sz++]=d;d=sig(d);}};add(r);for(int j=0;j<sz;j++){int d=a[inv[j]];if(label[d]<0)add(d);}assert(sz==n);string key(n,'\0');for(int j=0;j<n;j++)key[j]=char(label[a[inv[j]]]);if(best.empty()||key<best)best=move(key);}return best;}
Map decode(const string&s){Map a;for(unsigned char x:s)a.push_back(x);return a;}
bool simple(const Map&a){for(int v=0;v<(int)a.size()/3;v++){int x=a[3*v]/3,y=a[3*v+1]/3,z=a[3*v+2]/3;if(x==v||y==v||z==v||x==y||x==z||y==z)return false;}return true;}
int main(int argc,char**argv){int cap=argc>1?stoi(argv[1]):42;int maxlev=argc>2?stoi(argv[2]):100;unordered_set<string> cur{canon(base())};set<int> spectrum;set<pair<int,int>> gadgets;uint64_t all=0;for(int lev=0;!cur.empty();lev++){
 if(lev>=maxlev){cerr<<"INCOMPLETE\n";return 3;}unordered_set<string> next;size_t ns=0;int minc=cap,maxc=0;uint64_t trials=0,passed=0;for(const string&key:cur){Map a=decode(key);Faces f=faces(a);int c=cycles(f,cap);assert(c<=cap);minc=min(minc,c);maxc=max(maxc,c);if(simple(a)){ns++;spectrum.insert(c);vector<int> p;assert(cycles(f,cap,&p,&a)==c);for(int t:p){int w=t*(t-1)/2-(c-t);if(w>=0)gadgets.insert({t,w});}}
  for(const auto&face:f.darts)for(int i=0;i<(int)face.size();i++)for(int j=i;j<(int)face.size();j++){trials++;Map child=ear(a,face[i],face[j]);Faces cf=faces(child);int q=cycles(cf,cap);assert(q>c);if(q<=cap){passed++;next.insert(canon(child));}}
 }
 all+=cur.size();cout<<"n "<<2+2*lev<<" maps "<<cur.size()<<" simplemaps "<<ns<<" cmin "<<minc<<" cmax "<<maxc<<" trials "<<trials<<" pass "<<passed<<" next "<<next.size()<<endl;cur=move(next);
 }
 cout<<"TOTAL "<<all<<" spectrum "<<spectrum.size()<<" gadgets "<<gadgets.size()<<"\nattained";for(int c:spectrum)cout<<" "<<c;cout<<"\nmissing";for(int c=1;c<=cap;c++)if(!spectrum.count(c))cout<<" "<<c;cout<<"\n";ofstream out("gadgets-"+to_string(cap)+".txt");for(auto [p,w]:gadgets)out<<p<<" "<<w<<"\n";
 return 0;
}
