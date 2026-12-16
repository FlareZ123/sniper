#include <bits/stdc++.h>
using namespace std; using S6=array<int,6>;
struct Group{
 vector<int> q,mul; int N; vector<vector<int>> ad,su,coords;vector<vector<int>> aut;
 Group(vector<int> z):q(z){N=1;for(int a:q){mul.push_back(N);N*=a;}ad.assign(N,vector<int>(N));su=ad;coords.assign(N,vector<int>(q.size()));for(int x=0;x<N;x++)for(int j=0;j<(int)q.size();j++)coords[x][j]=x/mul[j]%q[j]; for(int x=0;x<N;x++)for(int y=0;y<N;y++)for(int j=0;j<(int)q.size();j++){ad[x][y]+=(coords[x][j]+coords[y][j])%q[j]*mul[j];su[x][y]+=(coords[x][j]-coords[y][j]+q[j])%q[j]*mul[j];}}
 int times(int x,int a){int r=0;for(int j=0;j<(int)q.size();j++)r+=coords[x][j]*a%q[j]*mul[j];return r;}
 bool packing(S6 const&S){array<unsigned long long,8> seen{};auto put=[&](int x){auto &v=seen[x/64];auto m=1ull<<(x%64);if(v&m)return false;v|=m;return true;};put(0);for(int i=0;i<6;i++)for(int j=0;j<6;j++)if(i!=j)if(!put(su[S[i]][S[j]]))return false;for(int i=0;i<6;i++)for(int j=i+1;j<6;j++)for(int k=0;k<6;k++)if(k!=i&&k!=j)for(int l=k+1;l<6;l++)if(l!=i&&l!=j)if(!put(su[ad[S[i]][S[j]]][ad[S[k]][S[l]]]))return false;return true;}
 void buildaut(){vector<vector<int>> ims(q.size());for(int j=0;j<(int)q.size();j++)for(int x=0;x<N;x++)if(times(x,q[j])==0)ims[j].push_back(x);vector<int> s(q.size());function<void(int)>rec=[&](int i){if(i==(int)q.size()){vector<int> m(N),seen(N);for(int x=0;x<N;x++){int y=0;for(int j=0;j<(int)q.size();j++)y=ad[y][times(s[j],coords[x][j])];if(seen[y]++)return;m[x]=y;}aut.push_back(move(m));return;}for(auto x:ims[i]){s[i]=x;rec(i+1);}};rec(0);}
 vector<int> norm_t(){// for each f=2t normalize coordinatewise under units; enough to cover every tuple
 vector<int> ts;for(int t=0;t<N;t++){int f=ad[t][t];if(f==0)continue;bool ok=1;for(int j=0;j<(int)q.size();j++){int x=coords[f][j];if(x!=0&&q[j]%x)ok=0;}if(ok)ts.push_back(t);}return ts;}
};
int main(int argc,char**argv){vector<int> q;for(int i=1;i<argc;i++)q.push_back(atoi(argv[i]));Group g(q);int N=g.N;assert(N<=512);auto&ad=g.ad;auto&su=g.su;map<S6,long long> counts; long long tried=0,passed=0;auto ts=g.norm_t();for(int t:ts){int f=ad[t][t];for(int a=1;a<N;a++)if(a!=f)for(int b=a+1;b<N;b++)if(b!=f){int abt=su[ad[a][b]][t];for(int d=1;d<N;d++)if(d!=f&&d!=a&&d!=b){int e=su[abt][d];if(e<=d||e==f||e==a||e==b)continue;tried++;S6 S={a,b,0,d,e,f};if(!g.packing(S))continue;passed++;sort(S.begin(),S.end());counts[S]++;}}}
 cerr<<"N="<<N<<" ts="<<ts.size()<<" tested="<<tried<<" passed="<<passed<<" distinct="<<counts.size()<<"\n";
 if(counts.empty())return 0;g.buildaut();cerr<<"aut="<<g.aut.size()<<"\n";int cl=0;
 while(!counts.empty()){S6 S=counts.begin()->first;long long size=0;int count=0;for(auto&m:g.aut)for(int k=0;k<6;k++){S6 T;for(int i=0;i<6;i++)T[i]=m[su[S[i]][S[k]]];sort(T.begin(),T.end());auto it=counts.find(T);if(it!=counts.end()){size+=it->second;counts.erase(it);count++;}}assert(size>0);cout<<++cl<<" "<<size<<" "<<count;for(int a:S)cout<<" "<<a;cout<<"\n";}cerr<<"classes="<<cl<<"\n";
}
