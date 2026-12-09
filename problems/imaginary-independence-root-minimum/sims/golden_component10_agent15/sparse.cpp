#include <bits/stdc++.h>
using namespace std; using U=uint32_t;using I=long long;
struct V {I a,b,c,d;V operator+(V v)const{return {a+v.a,b+v.b,c+v.c,d+v.d};}V operator*(I z)const{return {a*z,b*z,c*z,d*z};}bool operator<(const V&v)const{return tie(a,b,c,d)<tie(v.a,v.b,v.c,v.d);} I dot(V w)const{return a*w.a+b*w.b+c*w.c+d*w.d;}};
V X(V v){return {-v.d,v.a,v.b-3*v.d,v.c};}V T[4][11];
using Key=array<int,10>;
set<Key> enumerate(){set<Key>out;uint64_t raw=0,passed=0;for(int a=6;a<=9;a++)for(int b=6;b<=a;b++)for(int h=max(0,a+b-10);h<=b;h++){
  Key high{};for(int i=0;i<10;i++)high[i]=((i<a)?1:0)|((i<h || (i>=a&&i<a+b-h))?2:0);
  for(int e=14;e<=15;e++){int l=e-a-b;if(l<0||l>3)continue;Key cols=high;function<void(int,int)> rec=[&](int i,int n){if(n==0){raw++;int kmax=0;for(int c:cols)kmax=max(kmax,__builtin_popcount(c));if(kmax<4)return;passed++;vector<int>lo;for(int j=2;j<7;j++)if(any_of(cols.begin(),cols.end(),[&](int v){return v>>j&1;}))lo.push_back(j);vector<int>perm=lo;Key best{};best.fill(128);do{for(int sw=0;sw<=int(a==b);sw++){Key k{};for(int c=0;c<10;c++){int v=cols[c];int z=sw?((v&1)<<1)|((v&2)>>1):(v&3);for(int j=0;j<(int)lo.size();j++)if(v>>perm[j]&1)z|=1<<(j+2);k[c]=z;}sort(k.begin(),k.end());best=min(best,k);}}while(next_permutation(perm.begin(),perm.end()));out.insert(best);return;}for(int p=i;p<=50-n;p++){int row=2+p/10,col=p%10;cols[col]^=1<<row;rec(p+1,n-1);cols[col]^=1<<row;}};rec(0,l);}
 }cerr<<"RAW "<<raw<<" passed "<<passed<<" distinct "<<out.size()<<"\n";return out;}
struct States{vector<V> f;vector<unsigned char> cap,right;vector<int> dims,stride;vector<vector<int>> nei;vector<int> sizes;int N;vector<int> group_side;vector<V> f1,f2,f3;V base;vector<vector<V>> lists;States(const Key &key){
 // Group equal cross neighborhoods independently on the two clique sides.
 map<int,int> K,Q;for(int m:key)K[m]++;for(int q=0;q<7;q++){int m=0;for(int k=0;k<10;k++)if(key[k]>>q&1)m|=1<<k;Q[m]++;}
 vector<int> reps;for(auto [m,c]:K){dims.push_back(c+1);sizes.push_back(c);group_side.push_back(0);reps.push_back(m);}for(auto [m,c]:Q){dims.push_back(c+1);sizes.push_back(c);group_side.push_back(1);int q=0;for(;q<7;q++){int v=0;for(int k=0;k<10;k++)if(key[k]>>q&1)v|=1<<k;if(v==m)break;}reps.push_back(q);}
 int G=dims.size();nei.resize(G);N=1;for(int i=0;i<G;i++){stride.push_back(N);N*=dims[i];for(int j=0;j<G;j++)if(group_side[i]!=group_side[j]){int k=group_side[i]?j:i,q=group_side[i]?i:j;if(!(reps[k]>>reps[q]&1))nei[i].push_back(j);}}
 f.resize(N);cap.resize(N);right.resize(N);f[0]={1,0,0,0};vector<int> c(G);set<V> s[4];for(int v=0;v<N;v++){if(v){int i=0;for(;i<G;i++){c[i]=v/stride[i]%dims[i];if(c[i])break;}for(int j=i+1;j<G;j++)c[j]=v/stride[j]%dims[j];int d=v-stride[i],z=d;for(int j:nei[i])z-=c[j]*stride[j];f[v]=f[d]+X(f[z]);cap[v]=max(int(cap[d]),1+int(cap[z]));right[v]=right[d]+group_side[i];}V w=f[v];for(int j=1;j<=3;j++){w=X(w);if(cap[v]<=10-j&&right[v]<=7-j)s[j].insert(w);}}
 base=f.back();lists.resize(4);for(int j=1;j<=3;j++)lists[j]=vector<V>(s[j].begin(),s[j].end());
 }
 pair<I,V> support(V w,bool chain=false){if(!chain){I score=base.dot(w);V v=base;for(int j=1;j<=3;j++){auto &s=lists[j];V z=*min_element(s.begin(),s.end(),[&](V a,V b){return a.dot(w)<b.dot(w);});I c=j==3?1:3;score+=c*z.dot(w);v=v+z*c;}return {score,v};}
 // Exact subset-min transform on the mixed-radix lattice. Store a selected
 // aggregate vector with each score, allowing cutting-plane separation.
 const I INF=LLONG_MAX/4;vector<I> s(N,INF);vector<V> v(N);for(int j=3;j>=1;j--){for(int a=0;a<N;a++){if(cap[a]>10-j||right[a]>7-j){s[a]=INF;continue;}V u=f[a];for(int i=0;i<j;i++)u=X(u);u=u*(j==3?1:3);if(j==3){s[a]=u.dot(w);v[a]=u;}else if(s[a]!=INF){s[a]+=u.dot(w);v[a]=v[a]+u;}}
   if(j>1)for(int i=0;i<(int)dims.size();i++)for(int a=0;a<N;a++)if(a/stride[i]%dims[i]&&s[a-stride[i]]<s[a]){s[a]=s[a-stride[i]];v[a]=v[a-stride[i]];}
 }
 int m=min_element(s.begin(),s.end())-s.begin();return {base.dot(w)+s[m],base+v[m]};}
};
vector<V> outer(){set<V>out;for(int i=0;i<10;i++)for(int j=i;j<10;j++)for(int k=max(0,i+j-10);k<=min({i,j,8});k++)out.insert(T[1][i]+T[1][j]+T[2][k]);return {out.begin(),out.end()};}
void print(V v){cout<<v.a<<' '<<v.b<<' '<<v.c<<' '<<v.d;}
int main(int argc,char**argv){for(int j=0;j<4;j++){V v{1,0,0,0};for(int i=0;i<j;i++)v=X(v);for(int k=0;k<=10;k++){T[j][k]=v;v=v+X(v);}}auto keys=enumerate();auto O=outer();string mode=argc>1?argv[1]:"generate";
 if(mode=="list"){for(auto k:keys){for(int c:k)cout<<c<<' ';cout<<'\n';}return 0;}
 if(mode=="generate"){cout<<keys.size()<<' '<<O.size()<<'\n';for(V v:O){print(v);cout<<'\n';}for(auto key:keys){States s(key);for(int v:key)cout<<v<<' ';cout<<'\n';print(s.base);cout<<'\n';for(int j=1;j<=3;j++){cout<<s.lists[j].size()<<'\n';for(V v:s.lists[j]){print(v);cout<<'\n';}}}return 0;}
 if(mode=="verify"){int count;cin>>count;assert(count==(int)keys.size());I minmargin=LLONG_MAX;int n=0;for(auto key:keys){Key k;for(int &x:k)cin>>x;assert(k==key);int chain;V w;cin>>chain>>w.a>>w.b>>w.c>>w.d;assert(chain==0||chain==1);States s(key);I z=s.support(w,chain).first+min_element(O.begin(),O.end(),[&](V a,V b){return a.dot(w)<b.dot(w);})->dot(w);I expect;cin>>expect;assert(z==expect&&z>0);minmargin=min(minmargin,z);n++;}cout<<"ALL EXACT "<<n<<" minmargin "<<minmargin<<'\n';return 0;}
 if(mode=="chain"){Key k;for(int&x:k)cin>>x;States s(k);V w;while(cin>>w.a>>w.b>>w.c>>w.d){auto [z,v]=s.support(w,true);auto t=*min_element(O.begin(),O.end(),[&](V a,V b){return a.dot(w)<b.dot(w);});v=v+t;cout<<z+t.dot(w)<<' ';print(v);cout<<endl;}return 0;}
}
