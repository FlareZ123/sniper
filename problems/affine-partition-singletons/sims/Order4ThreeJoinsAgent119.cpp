#include <bits/stdc++.h>
using namespace std;const int q=17,N=1419857;
int mod(int x){x%=17;return x<0?x+17:x;}int pw(int x,int n){int r=1;while(n--){r=r*x%17;}return r;}int inv(int x){return pw(x,15);}int cs[]={1,4,13,16};
using V4=array<int,5>;using V8=array<int,9>;using V12=array<int,13>;
template<size_t K> uint64_t pack(const array<int,K>&a){uint64_t k=0;for(int x:a)k=k*17+x;return k;}
template<size_t K> array<int,K> unpack(uint64_t k){array<int,K>a{};for(int i=K-1;i>=0;i--){a[i]=k%17;k/=17;}return a;}
template<size_t K> array<int,K> mul(array<int,K>a,int c){for(int &x:a)x=x*c%17;return a;}
struct P{uint64_t h8;int h4;uint8_t a,b,c,d;};vector<P> profiles;vector<vector<int>> by4(N);vector<int> anchors[N];vector<int> keylist,akey;V4 r4[72];V8 r8[72];V12 r12[72];
V12 H12(const P &p){V12 a{};for(int id:{p.a,p.b,p.c,p.d})for(int j=0;j<13;j++)a[j]=(a[j]+r12[id][j])%17;return a;}
int add3[4913][4913];int add2[289][289];
int main(int argc,char**argv){int start=argc>1?atoi(argv[1]):0;int stop=argc>2?atoi(argv[2]):1000000;for(int a=0;a<4913;a++)for(int b=0;b<4913;b++){int A=a,B=b,r=0,p=1;for(int j=0;j<3;j++){r+=(A%17+B%17)%17*p;A/=17;B/=17;p*=17;}add3[a][b]=r;}
for(int a=0;a<289;a++)for(int b=0;b<289;b++)add2[a][b]=((a/17+b/17)%17)*17+(a%17+b%17)%17;
for(int t=0;t<18;t++)for(int k=0;k<4;k++){int id=t*4+k,c=cs[k];for(int j=0;j<5;j++)r4[id][j]=(t==17?(j==4):pw(t,j))*c%17;for(int j=0;j<9;j++)r8[id][j]=(t==17?(j==8):pw(t,j))*c*c%17;for(int j=0;j<13;j++)r12[id][j]=(t==17?(j==12):pw(t,j))*c*c*c%17;}
for(int a=0;a<72;a++)for(int b=a+1;b<72;b++)for(int c=b+1;c<72;c++)for(int d=c+1;d<72;d++){if(a/4==d/4)continue;V4 h4{};V8 h8{};for(int i:{a,b,c,d}){for(int j=0;j<5;j++)h4[j]=(h4[j]+r4[i][j])%17;for(int j=0;j<9;j++)h8[j]=(h8[j]+r8[i][j])%17;}int k=pack(h4),i=profiles.size();profiles.push_back({pack(h8),k,(uint8_t)a,(uint8_t)b,(uint8_t)c,(uint8_t)d});if(by4[k].empty())keylist.push_back(k);by4[k].push_back(i);set<int>T{a/4,b/4,c/4,d/4};if(k&&T.count(0)&&T.count(17)&&(T.size()==2||T.count(1))){if(anchors[k].empty())akey.push_back(k);anchors[k].push_back(i);}}
cerr<<"profiles="<<profiles.size()<<" keys="<<keylist.size()<<" anchor_keys="<<akey.size()<<endl;
vector<int> us,g(17);for(int t=2;t<17;t++){us.push_back(t);g[t]=t*(t-1)%17;}vector<array<int,17>> scaled(N);
for(int k:keylist){auto v=unpack<5>(k);for(int c=0;c<17;c++)scaled[k][c]=pack(mul(v,c));}
vector<uint8_t> present(N);for(int k:keylist)present[k]=1;
for(int t0:{2,3}){int t1=t0==2?3:2;vector<int> test;for(int t:us)if(t!=t0&&t!=t1)test.push_back(t);int A[17],B[17];for(int t:us){A[t]=g[t]*inv(g[t0])%17*mod(t1-t)%17*inv(mod(t1-t0))%17;B[t]=g[t]*inv(g[t1])%17*mod(t-t0)%17*inv(mod(t1-t0))%17;}
vector<array<int,13>> second;for(int k:keylist){if(t0==3&&k!=0)continue;array<int,13> row;for(int j=0;j<13;j++)row[j]=scaled[k][B[test[j]]];second.push_back(row);}
vector<int> skeys;if(t0==2)skeys=keylist;else skeys={0};
long long tested=0,good4=0,nodes8=0,good8=0,good12=0,maxprod=0;int done=0;
for(int ka:akey){if(t0==2&&(done<start||done>=stop)){++done;continue;}int aH[13],aL[13];for(int j=0;j<13;j++){int x=scaled[ka][A[test[j]]];aH[j]=x/4913;aL[j]=x%4913;}
for(int si=0;si<(int)second.size();si++){tested++;auto &s=second[si];int kpred[17];kpred[t0]=ka;kpred[t1]=skeys[si];bool ok=1;for(int j=0;j<13;j++){int k=add2[aH[j]][s[j]/4913]*4913+add3[aL[j]][s[j]%4913];if(!present[k]){ok=0;break;}kpred[test[j]]=k;}if(!ok)continue;good4++;
vector<unordered_map<uint64_t,vector<int>>> H(17);for(int t:us){auto &D=t==t0?anchors[ka]:by4[kpred[t]];for(int i:D)H[t][pack(mul(unpack<9>(profiles[i].h8),inv(g[t])))].push_back(i);}
vector<int> ord=us;sort(ord.begin(),ord.end(),[&](int a,int b){return H[a].size()<H[b].size();});vector<int>C(ord.begin(),ord.begin()+6);vector<vector<int>> w(17,vector<int>(6));for(int t:us)for(int i=0;i<6;i++){int v=1;for(int j=0;j<6;j++)if(i!=j)v=mod(v*(t-C[j]))*inv(mod(C[i]-C[j]))%17;w[t][i]=v;}
long long prod=1;for(int t:C)prod*=H[t].size();maxprod=max(maxprod,prod);array<V8,6> vals;function<void(int)> dfs=[&](int d){if(d<6){for(auto &[k,L]:H[C[d]]){vals[d]=unpack<9>(k);dfs(d+1);}return;}nodes8++;vector<vector<int>> E(17);for(int t:us){V8 v{};for(int i=0;i<6;i++)for(int j=0;j<9;j++)v[j]=(v[j]+w[t][i]*vals[i][j])%17;auto it=H[t].find(pack(v));if(it==H[t].end())return;E[t]=it->second;}good8++;
vector<int>D=us;sort(D.begin(),D.end(),[&](int a,int b){return E[a].size()<E[b].size();});D.resize(10);vector<vector<int>> w12(17,vector<int>(10));for(int t:us)for(int i=0;i<10;i++){int v=1;for(int j=0;j<10;j++)if(i!=j)v=mod(v*(t-D[j]))*inv(mod(D[i]-D[j]))%17;w12[t][i]=v;}vector<set<V12>> K(17);for(int t:us)for(int j:E[t])K[t].insert(mul(H12(profiles[j]),inv(g[t])));array<V12,10>X;function<void(int)> dfs12=[&](int d){if(d<10){for(auto &h:K[D[d]]){X[d]=h;dfs12(d+1);}return;}for(int t:us){V12 v{};for(int i=0;i<10;i++)for(int j=0;j<13;j++)v[j]=(v[j]+w12[t][i]*X[i][j])%17;if(!K[t].count(v))return;}good12++;};dfs12(0);
};dfs(0);
}if(++done%100==0)cerr<<"progress t0="<<t0<<" anchors="<<done<<" tested="<<tested<<" good4="<<good4<<" nodes8="<<nodes8<<" good8="<<good8<<" good12="<<good12<<" maxprod="<<maxprod<<endl;
}cerr<<"FINAL t0="<<t0<<" anchors="<<done<<" tested="<<tested<<" good4="<<good4<<" nodes8="<<nodes8<<" good8="<<good8<<" good12="<<good12<<" maxprod="<<maxprod<<endl;}
}
