#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <map>
#include <set>
#include <unordered_map>
#include <vector>
using namespace std;
using U=uint32_t;using V=uint64_t;
int dot(U a,U b){return __builtin_parity(a&b);}
int ev(U a,int p,int w,int d){int s=0;for(int i=0;i<d;i++)if(p>>i&1)s^=(a>>(w*i))&((1<<w)-1);return s;}
vector<U> span(const vector<U>& b){vector<U> s{0};for(U a:b){int n=s.size();for(int i=0;i<n;i++)s.push_back(a^s[i]);}return s;}
vector<U> bas(vector<U> x){array<U,32> a{};vector<U>b;for(U y:x){U v=y;while(v){int j=31-__builtin_clz(v);if(a[j])v^=a[j];else{a[j]=v;b.push_back(y);break;}}}return b;}
U image(U a,int w,int d){U s=0;for(int p=0;p<(1<<d);p++)s|=1u<<ev(a,p,w,d);return s;}
vector<U> annih(U s,int w){vector<U> a;for(U x=1;x<(1u<<w);x++){bool ok=true;for(int p=0;p<(1<<w);p++)if((s>>p&1)&&dot(x,p)){ok=false;break;}if(ok)a.push_back(x);}return bas(a);}
vector<U> members(U s){vector<U> a;for(int p=0;p<32;p++)if(s>>p&1)a.push_back(p);return a;}
U tensor(U l,U p){U v=0;for(int j=0;j<4;j++)if(p>>j&1)v|=l<<(5*j);return v;}
U fromrows(array<int,5> a){U t=0;for(int i=0;i<5;i++)for(int j=0;j<3;j++)if(a[i]>>j&1)t|=1u<<(5*j+i);return t;}
array<U,5> M{0x0021,0x968e,0xa7d4,0xb55a,0x6d6d};
vector<U> K;array<U,32> pk{};
struct Syndrome{vector<U> forms;vector<U> good;int dim;};
map<pair<U,int>,Syndrome> S;
Syndrome makeSyn(U I,int f){
  vector<U> pb;for(int p=1;p<16;p++)if(!dot(p,f))pb.push_back(p);pb=bas(pb);assert(pb.size()==3);
  vector<U> la=annih(I,5),gens;for(U l:la)for(U p:pb)gens.push_back(tensor(l,p));int m=gens.size();
  vector<U> fs;for(U a:span(gens)){bool ok=true;for(U k:K)if(dot(a,k)){ok=false;break;}if(ok)fs.push_back(a);}fs=bas(fs);
  int n=fs.size();U bad=1; // zero always forbidden
  if(la.size()==3){ // rank <= 1 on 3x3 residual. A rank-one residual may be represented by b=y*f' with row on P_f
    for(int y=1;y<32;y++)for(int g=1;g<16;g++){
      U b=tensor(y,g),z=0;for(int i=0;i<n;i++)z|=dot(b,fs[i])<<i;bad|=1u<<z;
    }
  }
  vector<U> good;for(U z=0;z<(1u<<n);z++)if(!(bad>>z&1))good.push_back(z);
  assert(la.size()==2||la.size()==3);assert(n<=5);return {fs,good,n};
}
struct Group{vector<V> f;vector<U> values;};
Group commonZ(){Group g;vector<U> p=bas(members(pk[1]));assert(p.size()==2);for(int l=0;l<2;l++)for(U q:p)g.f.push_back(V(tensor(1,q))<<(20*(l+1)));for(U v=0;v<16;v++){int a=v&3,b=v>>2;if(a&&b&&a!=b)g.values.push_back(v);}assert(g.values.size()==6);return g;}
vector<Group> section(U t0,U t1){vector<Group> gs{commonZ()};for(int l=1;l<32;l++)if(l!=1){int r=0,b=__builtin_popcount(pk[l]);U u0=0,u1=0;for(int i=0;i<3;i++){u0|=dot(l,ev(t0,1<<i,5,3))<<i;u1|=dot(l,ev(t1,1<<i,5,3))<<i;}if(!u0||!u1||u0==u1){assert(b==2);int p=__builtin_ctz(pk[l]&~1u);U h=tensor(l,p);V v=0;if(!u0||u0==u1)v|=V(h)<<20;if(!u1||u0==u1)v|=V(h)<<40;gs.push_back({{v},{1}});}}
  assert(gs.size()==7);return gs;
}
// Returns exact existence of a joint section and one mixed lift, using dependencies among the linear forms.
bool compatible(const vector<Group>& gs,int &ndep){
  array<V,60> vec{};array<U,60> rel{};vector<U> deps;int m=0;
  for(auto &g:gs)for(V x:g.f){assert(m<32);U r=1u<<m++;while(x){int j=63-__builtin_clzll(x);if(vec[j]){x^=vec[j];r^=rel[j];}else{vec[j]=x;rel[j]=r;break;}}if(!x)deps.push_back(r);}
  ndep=deps.size(); if(!ndep)return true;
  // Map each allowed block assignment to its contribution to the dependency syndrome.
  vector<vector<U>> opt;int off=0;for(auto &g:gs){vector<U> z;for(U v:g.values){U y=0;for(int j=0;j<ndep;j++)y|=dot(v<<off,deps[j])<<j;z.push_back(y);}sort(z.begin(),z.end());z.erase(unique(z.begin(),z.end()),z.end());opt.push_back(z);off+=g.f.size();}
  // Subsets' syndrome sums; sorted increasing size is usually fastest.
  sort(opt.begin(),opt.end(),[](auto&a,auto&b){return a.size()<b.size();});vector<U> cur{0};for(auto &v:opt){vector<U> nxt;for(U a:cur)for(U b:v)nxt.push_back(a^b);sort(nxt.begin(),nxt.end());nxt.erase(unique(nxt.begin(),nxt.end()),nxt.end());cur.swap(nxt);if(cur.size()==(1ull<<ndep))return true;}return binary_search(cur.begin(),cur.end(),0);
}
int main(){for(U k:{1u,2u,4u,8u}){U a=0;for(int p=0;p<4;p++)for(int j=0;j<5;j++)a|=dot(k,ev(M[j],1<<p,4,4))<<(5*p+j);K.push_back(a);}assert(K==vector<U>({356753,924202,555926,475354}));for(int l=1;l<32;l++)for(int p=0;p<16;p++){bool ok=true;for(U k:K)if(dot(k,tensor(l,p))){ok=false;break;}if(ok)pk[l]|=1u<<p;}
  array<U,32768> im{};array<int,32768> rank{};set<U> images;for(U t=0;t<32768;t++){im[t]=image(t,5,3);rank[t]=__builtin_popcount(im[t])==4?2:__builtin_popcount(im[t])==8?3:__builtin_popcount(im[t])==2?1:0;if(rank[t]>=2)images.insert(im[t]);}
  for(U I:images)for(int f=1;f<16;f++)S[{I,f}]=makeSyn(I,f);
  cout<<"images="<<images.size()<<"\n";
  for(int form=0;form<8;form++){
    int i=form&1,j=form>>1&1,k=form>>2&1;U t0=fromrows({0,0,2,4,1+2*i+4*j}),t1=fromrows({0,1,0,4,k+2+4*(j^1)});array<U,4>L{0,t0,t1,t0^t1};auto base=section(t0,t1);long tot[5]{},empty[5]{},joint[5]{},pass[5]{};int maxdep=0;map<pair<int,int>,long> newpairs;vector<tuple<int,int,int>> wit;
    for(U t=0;t<32768;t++){
      if(t==0)continue;array<U,4> ts;int c=0;bool ok=true;for(int a=0;a<4;a++){ts[a]=t^L[a];if(ts[a]<t||rank[ts[a]]<2){ok=false;break;}c+=rank[ts[a]]==2;}if(!ok)continue;
      for(int f=1;f<16;f++){tot[c]++;auto gs=base;bool missing=false;for(int a=0;a<4;a++){
        auto &sy=S[{im[ts[a]],f}];if(sy.good.empty()){missing=true;break;}Group g;for(U h:sy.forms)g.f.push_back(V(h)|((a&1)?V(h)<<20:0)|((a&2)?V(h)<<40:0));g.values=sy.good;gs.push_back(g);
      }if(missing){empty[c]++;continue;}int dep=0;if(!compatible(gs,dep)){joint[c]++;newpairs[{c,f}]++;if(wit.size()<10)wit.emplace_back(t,f,dep);}else pass[c]++;maxdep=max(maxdep,dep);}
    }
    cout<<"form="<<form<<" t="<<t0<<","<<t1<<" maxdep="<<maxdep<<"\n";
    for(int c=0;c<=4;c++)cout<<c<<" total="<<tot[c]<<" empty="<<empty[c]<<" joint="<<joint[c]<<" pass="<<pass[c]<<"\n";
    for(auto [t,f,d]:wit)cout<<"witness "<<t<<","<<f<<" dependencies="<<d<<"\n";
    for(auto [p,n]:newpairs)cout<<"new c,f="<<p.first<<","<<p.second<<" count="<<n<<"\n";
  }
}
