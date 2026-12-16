#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <fstream>
#include <iostream>
#include <limits>
#include <numeric>
#include <set>
#include <tuple>
#include <unordered_map>
#include <vector>
using namespace std;
using Z=__int128_t;
using Key=uint64_t;
using Form=vector<int>;
struct Cert {
 int n,d,N; vector<Key> ex; unordered_map<Key,int> ids; vector<int> wt; vector<pair<int,int>> pairs;
 struct T { vector<int> off; vector<pair<int,int>> map; };
 vector<T> trans;
 static int fact(int k){int f=1;for(int i=1;i<=k;i++)f*=i;return f;}
 static int comb(int a,int b){return fact(a)/fact(b)/fact(a-b);}
 static int at(Key e,int j){return (e>>(4*j))&15;}
 void build(Key a,int left,int pos){if(pos==n-1){a|=Key(left)<<(4*pos);ids[a]=ex.size();ex.push_back(a);return;}for(int k=0;k<=left;k++)build(a|(Key(k)<<(4*pos)),left-k,pos+1);}
 Cert(int n0,int d0):n(n0),d(d0){assert(n<=15&&d<=6);build(0,d,0);N=ex.size();for(auto e:ex){int w=1;for(int i=0;i<n;i++)w*=fact(at(e,i));wt.push_back(w);}
  for(int i=0;i<n;i++)for(int j=i+1;j<n;j++){pairs.push_back({i,j});for(int z=0;z<2;z++){int ii=z?j:i,jj=z?i:j;T t;t.off.reserve(N+1);for(int k=0;k<N;k++){t.off.push_back(t.map.size());auto e=ex[k];int a=at(e,ii),b=at(e,jj);for(int l=0;l<=a;l++){Key f=e-(Key(l)<<(4*ii))+(Key(l)<<(4*jj));t.map.push_back({ids.at(f),comb(a,l)*(1<<(d-b-l))});}}t.off.push_back(t.map.size());trans.push_back(move(t));}}
 }
 void product(vector<Z>&f,const vector<const Form*>&forms,int j,Key e,int mult){if(j==(int)forms.size()){f[ids.at(e)]+=mult;return;}for(int i:*forms[j])product(f,forms,j+1,e+(Key(1)<<(4*i)),mult);}
 void term(vector<Z>&f,vector<const Form*> forms,int mult,const Form&H){while((int)forms.size()<d)forms.push_back(&H);assert((int)forms.size()==d);product(f,forms,0,0,mult);}
 vector<Z> polynomial(const vector<array<int,12>>&vs,int mask,int nonraw,bool center){
  Form H;array<Form,4>a,u,v,r;for(int j=0;j<n;j++){H.push_back(j);for(int i=0;i<4;i++){if(vs[j][3*i])a[i].push_back(j);if(vs[j][3*i+1])u[i].push_back(j);if(vs[j][3*i+2])v[i].push_back(j);if(i!=nonraw && !vs[j][3*i]&&!vs[j][3*i+1]&&(center||!vs[j][3*i+2]))r[i].push_back(j);}}
  auto conflict=[&](int i,int j){if(i>j)swap(i,j);int k=0;for(int x=0;x<4;x++)for(int y=x+1;y<4;y++,k++)if(x==i&&y==j)return bool(mask>>k&1);assert(false);return false;};
  vector<Z> f(N);auto add=[&](vector<const Form*> fs,int c){term(f,move(fs),c,H);};
  auto cover=[&](vector<const Form*> fs,vector<int> loss){int scale=1;if(center){int k=0;for(auto q:fs)for(int j=0;j<4;j++)if(q==&u[j]||q==&v[j])k++;scale=16>>k;}add(fs,343*scale);for(int i:loss){fs.push_back(&a[i]);add(fs,-1024*scale);fs.pop_back();}};
  for(int i=0;i<4;i++)for(int j=0;j<4;j++)if(i!=j){int k=-1,l=-1;for(int m=0;m<4;m++)if(m!=i&&m!=j){if(k<0)k=m;else l=m;}
   for(int bits=0;bits<4;bits++){if(bits==3&&conflict(k,l))continue;vector<const Form*>fs={&u[i],&v[j],bits&1?&r[k]:&a[k],bits&2?&r[l]:&a[l]};cover(fs,bits==3?vector<int>{k,l}:vector<int>{});}}
  for(int i=0;i<4;i++)for(int j=i+1;j<4;j++)for(int m=0;m<4;m++)if(m!=i&&m!=j){int h=6-i-j-m;
   cover({&u[i],&u[j],&v[m],&a[h]},{});cover({&u[i],&u[j],&v[m],&r[h]},{i,j,h});
   cover({&v[i],&v[j],&u[m],&a[h]},{});cover({&v[i],&v[j],&u[m],&r[h]},{i,j,h});}
  for(int i=0;i<4;i++)for(int j=i+1;j<4;j++){vector<int>T;for(int k=0;k<4;k++)if(k!=i&&k!=j)T.push_back(k);cover({&u[i],&u[j],&v[T[0]],&v[T[1]]},{0,1,2,3});}
  for(int i=0;i<4;i++){vector<int>T;for(int j=0;j<4;j++)if(i!=j)T.push_back(j);cover({&v[i],&u[T[0]],&u[T[1]],&u[T[2]]},T);cover({&u[i],&v[T[0]],&v[T[1]],&v[T[2]]},T);
   for(int bits=0;bits<8;bits++){bool ok=true;for(int j=0;j<3;j++)for(int k=j+1;k<3;k++)if((bits>>j&1)&&(bits>>k&1)&&conflict(T[j],T[k]))ok=false;if(!ok)continue;vector<const Form*>fs={&u[i],&v[i]};for(int j=0;j<3;j++)fs.push_back(bits>>j&1?&r[T[j]]:&a[T[j]]);cover(fs,bits==7?T:vector<int>{});}}
  if(center)add({&u[0],&u[1],&u[2],&u[3]},-686);
  return f;
 }
 static Z absz(Z x){return x<0?-x:x;}
 void normalize(vector<Z>&f){int shift=127;for(Z x:f)if(x){unsigned __int128 y=absz(x);int s=(uint64_t(y)?__builtin_ctzll(uint64_t(y)):64+__builtin_ctzll(uint64_t(y>>64)));shift=min(shift,s);if(shift==0)return;}if(shift==127)return;for(Z&x:f)x/=Z(1)<<shift;}
 vector<Z> split(const vector<Z>&f,int p){vector<Z>g(N);auto&t=trans[p];for(int i=0;i<N;i++)if(f[i])for(int j=t.off[i];j<t.off[i+1];j++){auto[k,c]=t.map[j];g[k]+=f[i]*c;}return g;}
 struct Result{bool ok;long long nodes;int depth;};
 Result verify(vector<Z> f,long long maxnodes=100000,int maxdepth=50){vector<pair<vector<Z>,int>> st;normalize(f);st.emplace_back(move(f),0);long long nodes=0;int md=0;
  while(!st.empty()){auto [f,dep]=move(st.back());st.pop_back();nodes++;md=max(md,dep);int m=-1;long double minv=0;Z mx=0;for(int i=0;i<N;i++){mx=max(mx,absz(f[i]));if(f[i]<0){long double val=(long double)f[i]*wt[i];if(m<0||val<minv){m=i;minv=val;}}}if(m<0)continue;if(nodes>maxnodes||dep>maxdepth||mx>=(Z(1)<<112))return {false,nodes,md};
   long double best=0;bool found=false;vector<Z> bg,bh;for(int p=0;p<(int)pairs.size();p++){auto[i,j]=pairs[p];if(!at(ex[m],i)||!at(ex[m],j))continue;
    auto g=split(f,2*p),h=split(f,2*p+1);long double sc=0;for(int q=0;q<N;q++){if(g[q]<0)sc-=(long double)g[q]*wt[q];if(h[q]<0)sc-=(long double)h[q]*wt[q];}if(!found||sc<best){found=true;best=sc;bg=move(g);bh=move(h);if(sc==0)break;}}
   if(!found)return {false,nodes,md};normalize(bg);normalize(bh);st.emplace_back(move(bg),dep+1);st.emplace_back(move(bh),dep+1);
  }return {true,nodes,md};
 }
};
int main(int argc,char**argv){ios::sync_with_stdio(false);cin.tie(nullptr);int n,d,center;cin>>n>>d>>center;Cert C(n,d);int k,mask,nonraw;while(cin>>k>>mask>>nonraw){vector<array<int,12>> vs(n);for(auto&v:vs)for(auto&x:v)cin>>x;auto r=C.verify(C.polynomial(vs,mask,nonraw,center));cout<<k<<" "<<mask<<" "<<nonraw<<" "<<r.ok<<" "<<r.nodes<<" "<<r.depth<<endl;if(!r.ok)return 1;}return 0;}
