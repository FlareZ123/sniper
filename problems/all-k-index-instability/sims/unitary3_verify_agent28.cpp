// Independent direct verifier for unitary rank-one certificates.
#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <map>
#include <set>
#include <unordered_map>
#include <vector>
using namespace std;using K=uint64_t;using V=array<int,3>;using M=array<V,3>;
struct F{int q,Q,p,d;vector<int> mod,bar,neg,units,cent;vector<vector<int>> ad,mu;
 F(int q0,bool pg):q(q0),Q(q*q),p(q==4?2:q),d(q==4?4:2){mod=q==2?vector<int>{1,1}:q==3?vector<int>{1,0}:q==4?vector<int>{1,1,0,0}:vector<int>{3,0};ad.assign(Q,vector<int>(Q));mu=ad;neg.assign(Q,-1);bar.resize(Q);
 auto digits=[&](int a){vector<int>v(d);for(int&i:v){i=a%p;a/=p;}return v;};auto enc=[&](vector<int>v){int z=0;for(int i=d-1;i>=0;--i)z=z*p+v[i];return z;};
 for(int a=0;a<Q;++a)for(int b=0;b<Q;++b){auto u=digits(a),v=digits(b);vector<int>s(d),z(2*d-1);for(int i=0;i<d;++i){s[i]=(u[i]+v[i])%p;for(int j=0;j<d;++j)z[i+j]=(z[i+j]+u[i]*v[j])%p;}for(int i=2*d-2;i>=d;--i)for(int j=0;j<d;++j)z[i-d+j]=(z[i-d+j]+p*p-z[i]*mod[j])%p;ad[a][b]=enc(s);mu[a][b]=enc(z);if(!ad[a][b])neg[a]=b;}
 for(int a=1;a<Q;++a){auto v=mu[a];sort(v.begin(),v.end());for(int i=0;i<Q;++i)assert(v[i]==i);}for(int a=0;a<Q;++a){int x=1,y=a,k=q;while(k){if(k&1)x=mu[x][y];y=mu[y][y];k>>=1;}bar[a]=x;if(mu[a][x]==1){units.push_back(a);if(pg||mu[a][mu[a][a]]==1)cent.push_back(a);}}
 }
 int dot(V a,V b,bool conj=false)const{int z=0;for(int i=0;i<3;++i)z=ad[z][mu[conj?bar[a[i]]:a[i]][b[i]]];return z;}
};
struct G{int q,Q,W,n;bool pg;F f;vector<V>vec;vector<M> g;unordered_map<K,int>ids;
 G(int q0,bool p):q(q0),Q(q*q),W(Q*Q*Q),pg(p),f(q,pg){vector<V>u;vec.resize(W);for(int x=0;x<W;++x){int y=x;for(int&i:vec[x]){i=y%Q;y/=Q;}if(f.dot(vec[x],vec[x],true)==1)u.push_back(vec[x]);}
 vector<K>keys;for(V b:u)for(V a:u){bool ok=true;for(int s:f.cent)if(code(scale(a,s))<code(a))ok=false;if(!ok||f.dot(a,b,true))continue;V c;for(int i=0;i<3;++i){int j=(i+1)%3,k=(i+2)%3;c[i]=f.bar[f.ad[f.mu[a[j]][b[k]]][f.neg[f.mu[a[k]][b[j]]]]];}assert(f.dot(a,c,true)==0&&f.dot(b,c,true)==0&&f.dot(c,c,true)==1);int det=0;for(int i=0;i<3;++i){int j=(i+1)%3,k=(i+2)%3;det=f.ad[det][f.mu[a[i]][f.ad[f.mu[b[j]][c[k]]][f.neg[f.mu[b[k]][c[j]]]]]];}assert(det==1);if(pg){for(int s:f.units)keys.push_back(key({a,b,scale(c,s)}));}else keys.push_back(key({a,b,c}));}
 sort(keys.begin(),keys.end());assert(adjacent_find(keys.begin(),keys.end())==keys.end());n=keys.size();assert(n==q*q*q*(q*q-1)*(q*q*q+1)/(pg?1:(q%3==2?3:1)));ids.reserve(n*2);for(K k:keys){K r=k;M a;for(V&v:a){v=vec[r%W];r/=W;}ids.emplace(k,g.size());g.push_back(a);}}
 int code(V a)const{return a[0]+Q*(a[1]+Q*a[2]);}V scale(V a,int s)const{for(int&i:a)i=f.mu[i][s];return a;}
 K key(M a)const{return code(a[0])+K(W)*(code(a[1])+K(W)*code(a[2]));}
 int find(M a)const{K m=key(a);int s0=1,c0=code(a[0]);for(int s:f.cent){int x=code(scale(a[0],s));if(x<c0){s0=s;c0=x;}}if(s0!=1){for(V&v:a)v=scale(v,s0);m=key(a);}auto it=ids.find(m);assert(it!=ids.end());return it->second;}
 int e()const{return find({V{1,0,0},V{0,1,0},V{0,0,1}});}
 int mul(int a,int b)const{assert(0<=a&&a<n&&0<=b&&b<n);const M&A=g[a],&B=g[b];M C;for(int i=0;i<3;++i){V row={A[0][i],A[1][i],A[2][i]};for(int j=0;j<3;++j)C[j][i]=f.dot(row,B[j]);}return find(C);}
 void check(const vector<int>&a,const vector<int>&b,bool maximal=true)const{vector<uint8_t>hit(n);for(int x:a)for(int y:b){int z=mul(x,y);assert(!hit[z]);hit[z]=1;}if(maximal)for(int y=0;y<n;++y){bool yes=false;for(int x:a)if(hit[mul(x,y)]){yes=true;break;}assert(yes);}}
};
vector<int> readvec(){int n;cin>>n;assert(cin&&n>0);vector<int>v(n);for(int&i:v)cin>>i;assert(cin);return v;}
int main(int argc,char**argv){int q=atoi(argv[1]);bool pg=atoi(argv[2]);G g(q,pg);int e=g.e();if(argc==3){set<int> orders;for(int x=0;x<g.n;++x){int a=e,k=0;do{a=g.mul(a,x);++k;}while(a!=e);orders.insert(k);}assert(q==2&&!pg&&orders==set<int>({1,2,3,4}));cout<<"INDEPENDENT PASS PSU3(2) element orders 1,2,3,4\n";return 0;}
 int lo=atoi(argv[3]),hi=atoi(argv[4]);bool bridge=argc>5&&atoi(argv[5]);for(int k=lo;k<=hi;++k){int Q,P,K,trial,ext;cin>>Q>>P>>K>>trial>>ext;assert(cin&&Q==q&&P==pg&&K==k&&trial>=0&&trial<1000&&ext==(bridge&&k==hi));auto a=readvec(),b=readvec(),c=readvec();assert(a.size()==size_t(k)&&b.size()!=c.size());g.check(a,b);g.check(a,c);if(ext){auto B3=readvec();int h,t,cyclic;cin>>h>>t>>cyclic;assert(cin&&(cyclic==0||cyclic==1)&&b==vector<int>({e,t})&&c.size()>2);int h2=g.mul(h,h);vector<int>H={e,h,h2,t,g.mul(h,t),g.mul(h2,t)};assert(set<int>(H.begin(),H.end()).size()==6&&g.mul(t,t)==e);vector<int>steps;if(cyclic){assert(g.mul(h2,h)==t&&g.mul(H[5],h)==e);steps={h,H[5]};assert(B3==vector<int>({e,h2,H[4]}));}else{assert(g.mul(h2,h)==e&&g.mul(g.mul(t,h),t)==h2);steps={H[4],H[5]};assert(B3==vector<int>({e,h,h2}));}g.check(a,B3,false);map<int,vector<int>>blocks;for(int x:a){int m=g.n;for(int y:H)m=min(m,g.mul(x,y));blocks[m].push_back(x);}for(auto&kv:blocks){auto &v=kv.second;assert(v.size()==2);bool valid=false;for(int s:steps)if(g.mul(v[0],s)==v[1])valid=true;assert(valid);}}}
 string extra;assert(!(cin>>extra));cout<<"INDEPENDENT PASS q="<<q<<" pg="<<pg<<" sizes "<<lo<<".."<<hi<<" bridge="<<bridge<<'\n';}
