#include <array>
#include <algorithm>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <numeric>
#include <set>
#include <vector>
#include <fstream>
#include <limits>
using namespace std;
using U=uint64_t;using V=vector<U>;using W=vector<int>;using J=pair<V,W>;
const int INF=1000000000;
struct Row{J j; V y,bits;W z;};int K,O,L;int fac,offset;
vector<int> perm,accept,sp,sa;vector<vector<vector<int>>> T;vector<vector<array<int,2>>> S;vector<V>B,init;vector<W>D,si;vector<vector<Row>> levels;
U checked(__uint128_t x){assert(x<=numeric_limits<U>::max());return (U)x;}
J swapj(const J&j){J r={V(K),W(L)};for(int i=0;i<K;i++)r.first[i]=j.first[perm[i]];for(int i=0;i<L;i++)r.second[i]=j.second[sp[i]];return r;}
J canon(const J&j){return min(j,swapj(j));}
J step(const J&v,int op){J w={V(K),W(L,INF)};for(int i=0;i<K;i++)if(v.first[i])for(int j:T[i][op])w.first[j]=checked((__uint128_t)w.first[j]+v.first[i]);for(int i=0;i<L;i++)if(v.second[i]!=INF)for(int b=0;b<2;b++){int j=S[i][op][b];if(j>=0)w.second[j]=min(w.second[j],v.second[i]+b);}return canon(w);}
Row row(J j){Row r;r.j=move(j);r.bits.resize((K+63)/64);for(int i=0;i<K;i++)if(r.j.first[i])r.bits[i/64]|=1ULL<<(i%64);r.y.resize(B.size());for(int i=0;i<K;i++)if(r.j.first[i])for(size_t b=0;b<B.size();b++)r.y[b]=checked((__uint128_t)r.y[b]+(__uint128_t)r.j.first[i]*B[b][i]);r.z.resize(D.size(),INF);for(size_t d=0;d<D.size();d++)for(int i:D[d])r.z[d]=min(r.z[d],r.j.second[i]);return r;}
bool dom(const Row&v,const Row&w,int gap){for(size_t i=0;i<v.bits.size();i++)if(w.bits[i]&~v.bits[i])return false;for(int i=0;i<K;i++)if(w.j.first[i]>v.j.first[i])return false;int dz=L?INF:0;for(size_t i=0;i<v.z.size();i++)if(v.z[i]!=INF){if(w.z[i]==INF)return false;dz=min(dz,v.z[i]-w.z[i]);}assert(dz<INF);long long need=gap-dz;if(need<=0)return true;U k=(need+fac-1)/fac;for(size_t i=0;i<v.y.size();i++)if((__uint128_t)w.y[i]+k>v.y[i])return false;return true;}
vector<Row> orientations(const vector<J>&vs){vector<Row>out;for(const J&v:vs){out.push_back(row(v));J w=swapj(v);if(w!=v)out.push_back(row(move(w)));}return out;}
vector<J> prune(vector<J>vs){sort(vs.begin(),vs.end(),[](const J&a,const J&b){U A=accumulate(a.first.begin(),a.first.end(),U(0)),B=accumulate(b.first.begin(),b.first.end(),U(0));return A!=B?A<B:a<b;});vector<J>keep;vector<array<Row,2>>ors;for(J&v:vs){Row r=row(v);bool ok=true;for(const auto&w:ors)if(dom(r,w[0],0)||dom(r,w[1],0)){ok=false;break;}if(!ok)continue;Row sw=row(swapj(v));for(int i=(int)ors.size()-1;i>=0;i--)if(dom(ors[i][0],r,0)||dom(ors[i][0],sw,0)){ors.erase(ors.begin()+i);keep.erase(keep.begin()+i);}keep.push_back(v);ors.push_back({move(r),move(sw)});}return keep;}
U output(const J&v){U out=0;for(int i=0;i<K;i++)if(accept[i])out=checked((__uint128_t)out+v.first[i]);int z=L?INF:offset;for(int i=0;i<L;i++)if(sa[i])z=min(z,v.second[i]);assert(z<INF);return checked((__uint128_t)fac*out+z);}
int main(int argc,char**argv){if(argc<2)return 2;ifstream in(argv[1]);assert(in);int b,l,d;in>>K>>O>>b>>l>>L>>d;assert(K>0&&(O==27||O==6)&&b>0&&l==3&&L>=0&&d>=0);assert((L==0)==(d==0));fac=(!L&&O==27)?3:2;offset=(!L&&O==6)?2:0;perm.resize(K);for(int&i:perm){in>>i;assert(i>=0&&i<K);}for(int i=0;i<K;i++)assert(perm[perm[i]]==i);accept.resize(K);for(int&i:accept){in>>i;assert(i==0||i==1);}T.resize(K,vector<vector<int>>(O));for(auto&v:T)for(auto&t:v){int c;in>>c;assert(c>=0&&c<=2);t.resize(c);for(int&i:t){in>>i;assert(i>=0&&i<K);}}B.resize(b,V(K));for(auto&v:B)for(U&x:v)in>>x;init.resize(l,V(K));for(auto&v:init)for(U&x:v)in>>x;sp.resize(L);for(int&i:sp){in>>i;assert(i>=0&&i<L);}for(int i=0;i<L;i++)assert(sp[sp[i]]==i);sa.resize(L);for(int&i:sa){in>>i;assert(i==0||i==1);}S.resize(L,vector<array<int,2>>(O));for(auto&v:S)for(auto&t:v)for(int&i:t){in>>i;assert(i>=-1&&i<L);}D.resize(d);for(W&v:D){int x;in>>x;v.resize(x);for(int&i:v){in>>i;assert(i>=0&&i<L);}assert(is_sorted(v.begin(),v.end()));}si.resize(l,W(L));for(auto&v:si)for(int&x:v)in>>x;assert(in);int limit=argc>=3?stoi(argv[2]):30;assert(limit>=2&&limit<=40);
 auto colback=[&](const V&b,int op){V a(K);for(int i=0;i<K;i++)for(int j:T[i][op])a[i]=checked((__uint128_t)a[i]+b[j]);return a;};auto covered=[&](const V&v){for(const V&b:B){bool ok=true;for(int i=0;i<K;i++)if(b[i]>v[i]){ok=false;break;}if(ok)return true;}return false;};V a(K);for(int i=0;i<K;i++)a[i]=accept[i];assert(covered(a));for(const V&b:B)for(int op=0;op<O;op++)assert(covered(colback(b,op)));
 set<W>ds(D.begin(),D.end());W acc;for(int i=0;i<L;i++)if(sa[i])acc.push_back(i);if(L)assert(ds.count(acc));for(const W&w:D)for(int op=0;op<O;op++)for(int bit=0;bit<2;bit++){W pre;for(int i=0;i<L;i++)if(binary_search(w.begin(),w.end(),S[i][op][bit]))pre.push_back(i);assert(ds.count(pre));}
 vector<vector<J>> keep(limit+1);levels.resize(limit+1);set<J>C;for(int i=0;i<l;i++)C.insert(canon({init[i],si[i]}));keep[2]=prune(vector<J>(C.begin(),C.end()));levels[2]=orientations(keep[2]);for(const J&v:keep[2])assert(output(v)>=2);
 for(int n=3;n<=limit;n++){C.clear();for(const J&v:keep[n-1])for(int op=0;op<O;op++)C.insert(step(v,op));size_t red=0;vector<J>rem;for(const J&v:C){Row r=row(v);bool ok=false;for(int s=n-1;s>=2&&!ok;s--)for(const Row&w:levels[s])if(dom(r,w,n-s)){ok=true;break;}if(ok)red++;else rem.push_back(v);}keep[n]=prune(move(rem));levels[n]=orientations(keep[n]);U low=numeric_limits<U>::max();for(const J&v:keep[n])low=min(low,output(v));cout<<n<<" cand "<<C.size()<<" red "<<red<<" keep "<<keep[n].size()<<" min "<<(low==numeric_limits<U>::max()?string("--"):to_string(low))<<endl;if(low!=numeric_limits<U>::max()&&low<(U)n){cout<<"COUNTEREXAMPLE at "<<n<<endl;return 3;}if(keep[n].empty()){cout<<"PASS closes "<<n<<endl;return 0;}}
 cout<<"OPEN"<<endl;return 4;}
