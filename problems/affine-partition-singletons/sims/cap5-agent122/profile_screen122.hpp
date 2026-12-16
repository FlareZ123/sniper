#pragma once
#define GRAPH_LINE_CAP 5
#define MULTISECANT_LIBRARY
#include "../multisecant_csp122.cpp"
uint64_t ec(const E&e){uint64_t x=0;for(int d=0;d<18;d++)x|=uint64_t(e[d])<<(3*d);return x;}
Mask em(const E&e){Mask x=0;for(int d=0;d<18;d++)if(e[d])x|=1u<<d;return x;}
Perm pinv(Perm a){Perm b{};for(int i=0;i<18;i++)b[a[i]]=i;return b;}
struct Catalog{E e;vector<array<uint16_t,18>> types;};
struct Mapping{int cat;Perm dir;};
struct View{const Catalog*cat=nullptr;Perm dir{};int c=0;bool allowed=true;};
vector<Catalog> cats;
array<Perm,1<<18> supportmap;
vector<char> hasmap(1<<18);
unordered_map<uint64_t,Mapping> profilemap;
unordered_map<uint64_t,View> viewcache;
static bool compat_types[4913][4913];
int tripcode(Trip a){return (a[0]*17+a[1])*17+a[2];}
void prepare_screen(){
 set<Trip> types; map<E,int> idx;
 for(int c=8;c<=10;c++){
  ifstream f("graphs"+to_string(c)+".txt");assert(f);string line;
  while(getline(f,line)){
   istringstream s(line);E e{};for(auto &x:e){int j;s>>j;x=j;}
   vector<int> z(18-c);for(auto &x:z)s>>x;assert(s);
   int id;auto it=idx.find(e);if(it==idx.end()){id=cats.size();idx.emplace(e,id);cats.push_back({e,{}});}else id=it->second;
   Raw R=interpolate(e,z);array<uint16_t,18>a{};for(int d=0;d<18;d++)if(e[d]){
    V2 v=d==17?V2{0,1}:V2{1,d};auto M=eval(R,13-c,v);
    if(e[d]==1){assert(M[0]);int g=iv[M[0]];for(int &x:M)x=m(x*g);M=affine(M,1,m(-M[1]));Trip t=canon({M[2],M[3],M[4]});types.insert(t);a[d]=tripcode(t);}
    else{assert(!M[0]);int j=1;while(j<=4&&!M[j])j++;a[d]=5000+j;}
   }
   cats[id].types.push_back(a);
  }
 }
 for(int c=8;c<=10;c++)for(Mask s=1u<<17;s<(1u<<18);s++)if(__builtin_popcount(s)==c&&!hasmap[s]){
  for(auto p:perms){Mask t=permute(s,p);if(!hasmap[t]){hasmap[t]=true;supportmap[t]=pinv(p);}}
 }
 // Same support representative as the graph enumerator. Only stabilizer images
 // are needed in this smaller dictionary; the support transport handles PGL.
 map<Mask,vector<Perm>> stab;
 for(int i=0;i<(int)cats.size();i++){
  auto e=cats[i].e;auto s=em(e);assert(cats[i].types.size()<=64);
  if(!stab.count(s)){vector<Perm> v;for(auto p:perms)if(permute(s,p)==s)v.push_back(p);stab.emplace(s,move(v));}
  for(auto p:stab[s]){auto k=ec(permute(e,p));auto it=profilemap.find(k);if(it==profilemap.end())profilemap.emplace(k,Mapping{i,pinv(p)});else assert(it->second.cat==i);}
 }
 for(auto a:types)for(auto b:types)compat_types[tripcode(a)][tripcode(b)]=compatible(a,b);
 cerr<<"catalogs="<<cats.size()<<" profilemap="<<profilemap.size()<<" types="<<types.size()<<"\n";
 viewcache.reserve(1000000);
}
const View& lookup(uint64_t code){auto i=viewcache.find(code);if(i!=viewcache.end())return i->second;View v;E e{};Mask s=0;for(int d=0;d<18;d++){e[d]=(code>>(3*d))&7;if(e[d]){s|=1u<<d;v.c++;}if(e[d]>4)v.allowed=false;}
 if(v.c==11)v.allowed=false;
 if(v.allowed&&8<=v.c&&v.c<=10){assert(hasmap[s]);Perm p=supportmap[s];auto it=profilemap.find(ec(permute(e,p)));if(it==profilemap.end())v.allowed=false;else{v.cat=&cats[it->second.cat];for(int d=0;d<18;d++)v.dir[d]=it->second.dir[p[d]];}}
 return viewcache.emplace(code,v).first->second;
}
bool allowed_pair(int a,int b){if(a>=5000||b>=5000)return a==b;return compat_types[a][b];}
// All high centers, exact pair arc consistency in the relaxed invariant keys.
// Multi edges use only first nonzero residue order (necessary, not sufficient).
bool arc_screen(const array<const View*,14>& v,const int D[14][14]){
 int n=0,ids[14];uint64_t live[14]{};for(int i=0;i<14;i++)if(v[i]&&v[i]->cat){ids[n++]=i;int k=v[i]->cat->types.size();live[i]=k==64?~0ull:(1ull<<k)-1;}
 // Small domains first, so an ordinary incompatible pair can kill early.
 sort(ids,ids+n,[&](int a,int b){return v[a]->cat->types.size()<v[b]->cat->types.size();});
 bool changed=true;while(changed){changed=false;
 for(int u=0;u<n;u++)for(int w=0;w<n;w++)if(u!=w){int i=ids[u],j=ids[w];auto &A=v[i]->cat->types,&B=v[j]->cat->types;int a=v[i]->dir[D[i][j]],b=v[j]->dir[D[j][i]];uint64_t keep=0;
  for(uint64_t s=live[i];s;s&=s-1){int f=__builtin_ctzll(s);int x=A[f][a];for(uint64_t t=live[j];t;t&=t-1){int g=__builtin_ctzll(t);if(allowed_pair(x,B[g][b])){keep|=1ull<<f;break;}}}
  if(!keep)return false;if(keep!=live[i]){live[i]=keep;changed=true;}
 }
 }
 return true;
}
