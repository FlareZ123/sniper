#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <cstdlib>
#include <iostream>
#include <map>
#include <set>
#include <vector>
using namespace std;
constexpr int M=6,K=729,K2=K*K;
int pw[13]={1};uint16_t ad[K][K],mu[K][K],ng[K],iv[K];
using V=array<int,2>;
int add(int a,int b){return ad[a][b];} int mul(int a,int b){return mu[a][b];} int sub(int a,int b){return add(a,ng[b]);}
int enc(V v){return v[0]+K*v[1];} V dec(int i){return {i%K,i/K};}
V vadd(V a,V b){return {add(a[0],b[0]),add(a[1],b[1])};} V sc(int s,V v){return {mul(s,v[0]),mul(s,v[1])};}
void init(){for(int i=1;i<=12;i++)pw[i]=3*pw[i-1];for(int a=0;a<K;a++)for(int b=0;b<K;b++){int s=0;for(int j=0;j<M;j++)s+=((a/pw[j]+b/pw[j])%3)*pw[j];ad[a][b]=s;}for(int a=0;a<K;a++)ng[a]=add(a,a);
 int mod=0; for(int p=1;p<K;p++){if(p%3==0)continue;for(int a=0;a<K;a++){int x=a;int powers[6];for(int j=0;j<6;j++){powers[j]=x;int hi=x/pw[5];x=(x*3)%K;if(hi)x=sub(x,hi==1?p:add(p,p));}for(int b=0;b<K;b++){int t=0;for(int j=0;j<6;j++){int d=(b/pw[j])%3;if(d)t=add(t,d==1?powers[j]:add(powers[j],powers[j]));}mu[a][b]=t;}}
 bool ok=true;for(int a=1;a<K;a++){iv[a]=0;for(int b=1;b<K;b++)if(mu[a][b]==1){iv[a]=b;break;}if(!iv[a]){ok=false;break;}}if(ok){mod=p;break;}}
 assert(mod);cout<<"modulus lower digits="<<mod<<endl;
}
vector<int> span(const vector<int>& basis){vector<int>s{0};for(int b:basis){auto prev=s;for(int c=1;c<3;c++)for(int x:prev)s.push_back(add(x,mul(c,b)));}sort(s.begin(),s.end());assert(unique(s.begin(),s.end())==s.end());return s;}
vector<int> basis1(const vector<int>& s){vector<int>b{1};auto t=span(b);for(int x:s)if(!binary_search(t.begin(),t.end(),x)){b.push_back(x);t=span(b);if(t==s)break;}assert(b.size()==3&&t==s);return b;}
vector<int> canon(const vector<int>& s){vector<int>best;for(int x:s)if(x){vector<int>v;for(int y:s)v.push_back(mul(iv[x],y));sort(v.begin(),v.end());if(best.empty()||v<best)best=v;}return best;}
vector<vector<int>> orbit3(){set<vector<int>>all;int count=0;for(int i=0;i<6;i++)for(int j=i+1;j<6;j++)for(int l=j+1;l<6;l++){int p[3]={i,j,l};vector<pair<int,int>>pos;for(int r=0;r<3;r++)for(int c=p[r]+1;c<6;c++)if(c!=j&&c!=l&&c!=i)pos.push_back({r,c});for(int z=0;z<pw[pos.size()];z++){vector<int>b={pw[i],pw[j],pw[l]};for(int a=0;a<(int)pos.size();a++)b[pos[a].first]+=(z/pw[a]%3)*pw[pos[a].second];all.insert(canon(span(b)));count++;}}assert(count==33880);cout<<"orbits="<<all.size()<<endl;assert(all.size()==94);return {all.begin(),all.end()};}
vector<int> P;vector<int> pb;
vector<uint8_t> good(K2);vector<V> allowed;
array<vector<V>,6> choices;
V images[K];array<V,6> cols;uint64_t nodes[7],checks=0,wins=0,nonscalar=0,multfail=0;
map<vector<int>,int> expected;
void setup(const vector<int>& p){P=p;pb=basis1(P);fill(good.begin(),good.end(),0);allowed.clear();expected.clear();set<vector<int>> spaces;
 for(int x:P)if(x){vector<int>v;for(int y:P)v.push_back(mul(iv[x],y));sort(v.begin(),v.end());spaces.insert(v);}
 for(auto&v:spaces)for(int a:v)if(a>=3){auto t=span({1,a});for(int b:v)if(!binary_search(t.begin(),t.end(),b)){int idx=enc({a,b});assert(!good[idx]);good[idx]=1;allowed.push_back({a,b});}}
 for(int w=1;w<K;w++){vector<int> v;for(int x:P)v.push_back(mul(w,x));sort(v.begin(),v.end());expected[v]++;}
 for(int j=1;j<M;j++){choices[j].clear();for(V a:allowed)choices[j].push_back(sc(pw[j],a));}
}
void leaf(){bool scalar=true;for(int j=0;j<M;j++)if(cols[j]!=sc(pw[j],cols[0]))scalar=false;
 // Check the full support multiset, even if the local pencil constraints suffice for the count.
 map<vector<int>,int> actual;for(int w=1;w<K;w++)actual[span({w,images[w][0],images[w][1]})]++;
 if(actual!=expected){multfail++;return;}wins++;if(!scalar){nonscalar++;cout<<"NONSCALAR P="<<pb[1]<<","<<pb[2]<<" cols=";for(V v:cols)cout<<v[0]<<","<<v[1]<<" ";cout<<endl;}
}
void dfs(int j){nodes[j]++;if(j==M){leaf();return;}int e=pw[j];
 for(V c:choices[j]){bool ok=true;for(int v=1;v<e;v++){int w=e+v;V z=vadd(c,images[v]);checks++;if(!good[enc(sc(iv[w],z))]){ok=false;break;}}if(!ok)continue;cols[j]=c;for(int v=0;v<e;v++){images[e+v]=vadd(c,images[v]);images[2*e+v]=vadd(sc(2,c),images[v]);}dfs(j+1);}
}
int main(int argc,char**argv){init();auto orbits=orbit3();int first=argc>1?atoi(argv[1]):0,last=argc>2?atoi(argv[2]):orbits.size();uint64_t allnodes[7]={},allchecks=0,allwins=0,allnonscalar=0,allmultfail=0;
 for(int i=first;i<last;i++){setup(orbits[i]);fill(nodes,nodes+7,0);checks=wins=nonscalar=multfail=0;images[0]={0,0};cols[0]={pb[1],pb[2]};images[1]=cols[0];images[2]=sc(2,cols[0]);assert(good[enc(cols[0])]);dfs(1);cout<<"orbit "<<i<<" P="<<pb[1]<<","<<pb[2]<<" support_orbit="<<expected.size()<<" allowed="<<allowed.size()<<" nodes=";for(int j=1;j<=6;j++)cout<<nodes[j]<<",";cout<<" checks="<<checks<<" wins="<<wins<<" nonscalar="<<nonscalar<<" multfail="<<multfail<<endl;for(int j=1;j<=6;j++)allnodes[j]+=nodes[j];allchecks+=checks;allwins+=wins;allnonscalar+=nonscalar;allmultfail+=multfail;}
 cout<<"TOTAL nodes=";for(int j=1;j<=6;j++)cout<<allnodes[j]<<",";cout<<" checks="<<allchecks<<" wins="<<allwins<<" nonscalar="<<allnonscalar<<" multfail="<<allmultfail<<endl;
}
