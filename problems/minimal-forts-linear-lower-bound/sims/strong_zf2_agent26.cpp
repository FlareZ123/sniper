// Exact all-order prefix compression; factor two rather than three.
#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <numeric>
#include <set>
#include <vector>
#include <fstream>
#include <limits>
using namespace std;
using U=uint64_t; using V=vector<U>;
struct Row{V v,y;vector<U> bits;};
int K,O;vector<int> perm,accept;vector<vector<vector<int>>> T;
vector<V>B,init;vector<vector<Row>> levels;
U checked(__uint128_t x){assert(x<=numeric_limits<U>::max());return (U)x;}
V swapv(const V&v){V w(K);for(int i=0;i<K;i++)w[i]=v[perm[i]];return w;}
V canon(const V&v){V w=swapv(v);return min(v,w);}
V step(const V&v,int op){V w(K);for(int i=0;i<K;i++)if(v[i])for(int j:T[i][op])w[j]=checked((__uint128_t)w[j]+v[i]);return canon(w);}
Row row(V v,bool proj=true){Row r;r.v=move(v);r.bits.resize((K+63)/64);for(int i=0;i<K;i++)if(r.v[i])r.bits[i/64]|=1ULL<<(i%64);if(proj){r.y.resize(B.size());for(int i=0;i<K;i++)if(r.v[i])for(size_t b=0;b<B.size();b++)r.y[b]=checked((__uint128_t)r.y[b]+(__uint128_t)r.v[i]*B[b][i]);}return r;}
bool dom(const Row&v,const Row&w){for(size_t i=0;i<v.bits.size();i++)if(w.bits[i]&~v.bits[i])return false;for(int i=0;i<K;i++)if(w.v[i]>v.v[i])return false;return true;}
bool diffok(const Row&v,const Row&w,U k){if(!dom(v,w))return false;for(size_t i=0;i<v.y.size();i++)if((__uint128_t)w.y[i]+k>v.y[i])return false;return true;}
vector<Row> orientations(const vector<V>&vs){vector<Row>out;for(const V&v:vs){out.push_back(row(v));V w=swapv(v);if(w!=v)out.push_back(row(move(w)));}return out;}
vector<V> prune(vector<V>vs){sort(vs.begin(),vs.end(),[](const V&a,const V&b){U A=accumulate(a.begin(),a.end(),U(0)),B=accumulate(b.begin(),b.end(),U(0));return A!=B?A<B:a<b;});vector<V>keep;vector<Row>ors;for(V&v:vs){Row r=row(v,false);bool ok=true;for(const Row&w:ors)if(dom(r,w)){ok=false;break;}if(ok){keep.push_back(v);ors.push_back(move(r));V w=swapv(v);if(w!=v)ors.push_back(row(move(w),false));}}return keep;}
U output(const V&v){U out=0;for(int i=0;i<K;i++)if(accept[i])out=checked((__uint128_t)out+v[i]);return out;}
int main(int argc,char**argv){if(argc<2)return 2;ifstream in(argv[1]);assert(in);int b,l;in>>K>>O>>b>>l;assert(K>0&&O==4&&b>0&&l==2);perm.resize(K);for(int&i:perm){in>>i;assert(i>=0&&i<K);}for(int i=0;i<K;i++)assert(perm[perm[i]]==i);accept.resize(K);for(int&i:accept){in>>i;assert(i==0||i==1);}T.resize(K,vector<vector<int>>(O));for(auto&v:T)for(auto&t:v){int c;in>>c;assert(c>=0&&c<=2);t.resize(c);for(int&i:t){in>>i;assert(i>=0&&i<K);}}B.resize(b,V(K));for(auto&v:B)for(U&x:v)in>>x;init.resize(l,V(K));for(auto&v:init)for(U&x:v)in>>x;assert(in);int limit=argc>=3?stoi(argv[2]):30;assert(limit>=2&&limit<=40);
 auto colback=[&](const V&b,int op){V a(K);for(int i=0;i<K;i++)for(int j:T[i][op])a[i]=checked((__uint128_t)a[i]+b[j]);return a;};auto covered=[&](const V&v){for(const V&b:B){bool ok=true;for(int i=0;i<K;i++)if(b[i]>v[i]){ok=false;break;}if(ok)return true;}return false;};V a(K);for(int i=0;i<K;i++)a[i]=accept[i];assert(covered(a));for(const V&b:B)for(int op=0;op<O;op++)assert(covered(colback(b,op)));
 vector<vector<V>> keep(limit+1);levels.resize(limit+1);set<V>C;for(const V&v:init)C.insert(canon(v));keep[2]=prune(vector<V>(C.begin(),C.end()));levels[2]=orientations(keep[2]);for(const V&v:keep[2])assert(2*output(v)+2>=2);
 for(int n=3;n<=limit;n++){C.clear();for(const V&v:keep[n-1])for(int op=0;op<O;op++)C.insert(step(v,op));size_t red=0;vector<V>rem;for(const V&v:C){Row r=row(v);bool ok=false;for(int s=n-1;s>=2&&!ok;s--)for(const Row&w:levels[s])if(diffok(r,w,(n-s+1)/2)){ok=true;break;}if(ok)red++;else rem.push_back(v);}keep[n]=prune(move(rem));levels[n]=orientations(keep[n]);U low=numeric_limits<U>::max();for(const V&v:keep[n])low=min(low,output(v));cout<<n<<" cand "<<C.size()<<" red "<<red<<" keep "<<keep[n].size()<<" min "<<(low==numeric_limits<U>::max()?string("--"):to_string(low))<<endl;if(low!=numeric_limits<U>::max()&&2*low+2<(U)n){cout<<"COUNTEREXAMPLE at "<<n<<endl;return 3;}if(keep[n].empty()){cout<<"PASS closes "<<n<<endl;return 0;}}
 cout<<"OPEN"<<endl;return 4;}
