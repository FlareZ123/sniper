#include <bits/stdc++.h>
using namespace std;const int q=17;
int mod(int x){x%=17;return x<0?x+17:x;}int pw(int x,int n){int r=1;while(n--){r=r*x%17;}return r;}int inv(int x){return pw(x,15);}int cs[]={1,4,13,16};
using V4=array<int,5>;using V8=array<int,9>;using V12=array<int,13>;
template<size_t N> uint64_t pack(const array<int,N>&a){uint64_t k=0;for(int x:a)k=k*17+x;return k;}
template<size_t N> array<int,N> unpack(uint64_t k){array<int,N>a{};for(int i=N-1;i>=0;i--){a[i]=k%17;k/=17;}return a;}
template<size_t N> array<int,N> mul(array<int,N>a,int c){for(int &x:a)x=x*c%17;return a;}
struct P{uint64_t h4,h8,h12lo;uint8_t a,b,c,d;};vector<P> profiles;unordered_map<uint64_t,vector<int>> by4;vector<int> anchors;
V4 r4[72];V8 r8[72];V12 r12[72];
V12 H12(const P &p){V12 a{};for(int id:{p.a,p.b,p.c,p.d})for(int j=0;j<13;j++)a[j]=(a[j]+r12[id][j])%17;return a;}
int main(){for(int t=0;t<18;t++)for(int k=0;k<4;k++){int id=t*4+k,c=cs[k];for(int j=0;j<5;j++)r4[id][j]=(t==17?(j==4):pw(t,j))*c%17;for(int j=0;j<9;j++)r8[id][j]=(t==17?(j==8):pw(t,j))*c*c%17;for(int j=0;j<13;j++)r12[id][j]=(t==17?(j==12):pw(t,j))*c*c*c%17;}
for(int a=0;a<72;a++)for(int b=a+1;b<72;b++)for(int c=b+1;c<72;c++)for(int d=c+1;d<72;d++){if(a/4==d/4)continue;V4 h4{};V8 h8{};for(int i:{a,b,c,d}){for(int j=0;j<5;j++)h4[j]=(h4[j]+r4[i][j])%17;for(int j=0;j<9;j++)h8[j]=(h8[j]+r8[i][j])%17;}uint64_t k=pack(h4);if(!k)continue;int i=profiles.size();profiles.push_back({k,pack(h8),0,(uint8_t)a,(uint8_t)b,(uint8_t)c,(uint8_t)d});by4[k].push_back(i);set<int>T{a/4,b/4,c/4,d/4};if(T.count(0)&&T.count(17)&&(T.size()==2||T.count(1)))anchors.push_back(i);}
cerr<<"profiles "<<profiles.size()<<" keys "<<by4.size()<<" anchors "<<anchors.size()<<endl;
for(int aa=2;aa<17;aa++){vector<int> us,g(17);for(int t=0;t<17;t++){g[t]=mod(t*(t-1)*(t-aa));if(g[t])us.push_back(t);}int t0=us[0];long long good4=0,nodes=0,good8=0,good12=0,maxprod=0;for(int a:anchors){V4 C=mul(unpack<5>(profiles[a].h4),inv(g[t0]));vector<vector<int>> D(17);bool ok=1;for(int t:us){auto it=by4.find(pack(mul(C,g[t])));if(it==by4.end()){ok=0;break;}D[t]=it->second;}if(!ok)continue;D[t0]={a};good4++;
vector<int> ord=us;sort(ord.begin(),ord.end(),[&](int a,int b){return D[a].size()<D[b].size();});vector<int>A(ord.begin(),ord.begin()+5);vector<unordered_map<uint64_t,vector<int>>> H(17);for(int t:us)for(int i:D[t])H[t][pack(mul(unpack<9>(profiles[i].h8),inv(g[t])))].push_back(i);
vector<vector<int>> w(17,vector<int>(5));for(int t:us)for(int i=0;i<5;i++){int v=1;for(int j=0;j<5;j++)if(i!=j)v=mod(v*(t-A[j]))*inv(mod(A[i]-A[j]))%17;w[t][i]=v;}
long long prod=1;for(int t:A)prod*=H[t].size();maxprod=max(maxprod,prod);array<V8,5> vals;function<void(int)> dfs=[&](int d){if(d<5){for(auto &[k,L]:H[A[d]]){vals[d]=unpack<9>(k);dfs(d+1);}return;}nodes++;vector<vector<int>> E(17);for(int t:us){V8 v{};for(int i=0;i<5;i++)for(int j=0;j<9;j++)v[j]=(v[j]+w[t][i]*vals[i][j])%17;auto it=H[t].find(pack(v));if(it==H[t].end())return;E[t]=it->second;}good8++;
vector<int>B=us;sort(B.begin(),B.end(),[&](int a,int b){return E[a].size()<E[b].size();});B.resize(9);vector<vector<int>> w12(17,vector<int>(9));for(int t:us)for(int i=0;i<9;i++){int v=1;for(int j=0;j<9;j++)if(i!=j)v=mod(v*(t-B[j]))*inv(mod(B[i]-B[j]))%17;w12[t][i]=v;}vector<set<V12>> K(17);for(int t:us)for(int j:E[t])K[t].insert(mul(H12(profiles[j]),inv(g[t])));array<V12,9>X;function<void(int)> dfs12=[&](int d){if(d<9){for(auto &h:K[B[d]]){X[d]=h;dfs12(d+1);}return;}for(int t:us){V12 v{};for(int i=0;i<9;i++)for(int j=0;j<13;j++)v[j]=(v[j]+w12[t][i]*X[i][j])%17;if(!K[t].count(v))return;}good12++;};dfs12(0);
};dfs(0);
}cerr<<"a="<<aa<<" good4="<<good4<<" nodes="<<nodes<<" good8="<<good8<<" good12="<<good12<<" maxprod="<<maxprod<<endl;}
}
