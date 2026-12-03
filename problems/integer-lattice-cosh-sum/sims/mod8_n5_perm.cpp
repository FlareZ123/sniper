// Exhaustive modulus-eight 5-coordinate signed-permutation comparison by lifts from q=4.
#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <map>
#include <numeric>
#include <string>
#include <unordered_map>
#include <vector>
using namespace std;
using Mask=uint32_t;using Group=vector<uint16_t>;
constexpr int N=1024,Q=32768,n=5,S=32;
uint16_t ad[N][N],fl[S][N],aut[9][N];
int key[N],ord4[N],hi8[Q],lo8[Q],sign8[S][Q];
uint16_t add8(uint16_t x,uint16_t y){int z=0;for(int i=0;i<n;i++)z|=(((x>>(3*i))+(y>>(3*i)))&7)<<(3*i);return z;}
uint16_t lift(uint16_t x){int z=0;for(int i=0;i<n;i++)z|=((x>>(2*i))&3)<<(3*i);return z;}
uint16_t top(int m){int z=0;for(int i=0;i<n;i++)if(m>>i&1)z|=4<<(3*i);return z;}
string enc(Group const&g){string s;s.reserve(2*g.size());for(int x:g){s.push_back(x&255);s.push_back(x>>8);}return s;}
vector<Group> groups;unordered_map<string,int> ids;
uint64_t extension_count=0,orbit_count=0,baseW_count=0,lift_count=0,raw_lift_count=0,signature_count=0,comparisons=0,collision_count=0,inequiv_count=0;
map<int,uint64_t> sizehist,collision_sizes,inequiv_sizes;
void init(){for(int x=0;x<N;x++){int o=1,abskey=0;for(int i=0;i<n;i++){int a=(x>>(2*i))&3;abskey|=min(a,4-a)<<(2*i);o=max(o,4/gcd(4,a));}ord4[x]=o;key[x]=abskey;for(int s=0;s<S;s++){int y=0;for(int i=0;i<n;i++){int a=(x>>(2*i))&3;if(s>>i&1)a=(-a)&3;y|=a<<(2*i);}fl[s][x]=y;}for(int i=0;i<n;i++)aut[i][x]=fl[1<<i][x];for(int i=0;i<n-1;i++){int a=(x>>(2*i))&3,b=(x>>(2*(i+1)))&3;aut[n+i][x]=(x&~(15<<(2*i)))|(b<<(2*i))|(a<<(2*(i+1)));}}
for(int x=0;x<N;x++)for(int y=0;y<N;y++){int z=0;for(int i=0;i<n;i++)z|=(((x>>(2*i))+(y>>(2*i)))&3)<<(2*i);ad[x][y]=z;}
for(int x=0;x<Q;x++){int lo=0,hi=0;for(int i=0;i<n;i++){int a=(x>>(3*i))&7;lo|=(a&3)<<(2*i);hi|=(a>>2)<<i;}lo8[x]=lo;hi8[x]=hi;for(int s=0;s<S;s++){int y=0;for(int i=0;i<n;i++){int a=(x>>(3*i))&7;if(s>>i&1)a=(-a)&7;y|=a<<(3*i);}sign8[s][x]=y;}}}
void enumerate(){groups.push_back({0});ids.emplace(enc(groups[0]),0);for(size_t qi=0;qi<groups.size();qi++){Group H=groups[qi];vector<uint8_t> used(N);for(int x:H)used[x]=1;sizehist[H.size()]++;for(int x=1;x<N;x++){if(used[x])continue;Group K=H;int jx=x,r=1;while(!binary_search(H.begin(),H.end(),jx)){for(int h:H)K.push_back(ad[h][jx]);jx=ad[jx][x];++r;}jx=x;for(int j=1;j<r;j++){if(gcd(j,r)==1)for(int h:H)used[ad[h][jx]]=1;jx=ad[jx][x];}sort(K.begin(),K.end());++extension_count;auto [it,fresh]=ids.emplace(enc(K),groups.size());if(fresh)groups.push_back(move(K));}}}
vector<Mask> subspaces(){vector<Mask> v{1};unordered_map<Mask,bool> seen;seen[1]=true;for(size_t i=0;i<v.size();i++){auto m=v[i];for(int a=1;a<S;a++)if(!(m>>a&1)){Mask w=m;for(int b=0;b<S;b++)if(m>>b&1)w|=Mask(1)<<(a^b);if(!seen[w]){seen[w]=true;v.push_back(w);}}}sort(v.begin(),v.end());assert(v.size()==374);return v;}
void basis(Group const&A,vector<int>&gen,vector<int>&ord,array<int,N>&par,array<int,N>&base){par.fill(-1);base.fill(-1);par[0]=base[0]=0;Group B{0};while(B.size()<A.size()){int best=-1,o=0;for(int x:A)if(par[x]<0&&ord4[x]>o){int h=0;bool ok=true;for(int j=1;j<ord4[x];j++){h=ad[h][x];if(par[h]>=0){ok=false;break;}}if(ok){best=x;o=ord4[x];}}assert(best>=0);int r=gen.size();gen.push_back(best);ord.push_back(o);Group old=B;int u=0,v=0;for(int j=1;j<o;j++){u=ad[u][best];v=add8(v,lift(best));for(int x:old){int y=ad[x][u];assert(par[y]<0);par[y]=par[x]^((j&1)<<r);base[y]=add8(base[x],v);assert(lo8[base[y]]==y);B.push_back(y);}}}sort(B.begin(),B.end());assert(B==A);}
vector<array<int,n>> perms;
Group makegroup(Group const&A,Mask W,array<int,N>const&base,array<int,N>const&par,array<int,S>const&shifts){Group out;for(int a:A)for(int w=0;w<S;w++)if(W>>w&1)out.push_back(base[a]^top(shifts[par[a]]^w));sort(out.begin(),out.end());assert(adjacent_find(out.begin(),out.end())==out.end());return out;}
vector<int> ggens(Group const&A,Mask W,array<int,N>const&base,array<int,N>const&par,array<int,S>const&shifts,vector<int>const&gen){vector<int> out;for(int a:gen)out.push_back(base[a]^top(shifts[par[a]]));for(int w=1;w<S;w++)if(W>>w&1)out.push_back(top(w));return out;}
int permute(int x,array<int,n>const&p){int y=0;for(int i=0;i<n;i++)y|=((x>>(3*p[i]))&7)<<(3*i);return y;}
bool signedpermeq(vector<int>const&gg,Group const&K){for(auto const&p:perms)for(int s=0;s<S;s+=2){bool ok=true;for(int x:gg)if(!binary_search(K.begin(),K.end(),sign8[s][permute(x,p)])){ok=false;break;}if(ok)return true;}return false;}
void printgens(vector<int>const&g){for(int x:g){cout<<"(";for(int i=0;i<n;i++)cout<<((x>>(3*i))&7)<<(i==n-1?") ":",");}cout<<endl;}
struct OrbitEntry{uint8_t parity,top,s;};
void test(Group const&A,int multiplier,vector<Mask>const&spaces){vector<int>gen,ord;array<int,N>par,base;basis(A,gen,ord,par,base);int r=gen.size();Mask tors=0;for(int a:A)if(ord4[a]<=2){int m=0;for(int i=0;i<n;i++)m|=(((a>>(2*i))&3)>>1)<<i;tors|=Mask(1)<<m;}assert(__builtin_popcount(tors)==(1<<r));
vector<vector<OrbitEntry>> entries;vector<uint8_t> seen(N);for(int a:A)if(!seen[key[a]]){seen[key[a]]=1;vector<OrbitEntry> row;for(int s=0;s<S;s++){int b=fl[s][a];if(par[b]>=0){int x=sign8[s][base[b]];assert(lo8[x]==a);row.push_back({uint8_t(par[b]),uint8_t(hi8[x]),uint8_t(s)});}}entries.push_back(move(row));}
vector<int>stab;for(int s=0;s<S;s++){bool ok=true;for(int g:gen)if(par[fl[s][g]]<0){ok=false;break;}if(ok)stab.push_back(s);}assert(stab.size()>=2);
for(Mask W:spaces)if((W&tors)==tors){++baseW_count;array<int,S>qi;qi.fill(-1);vector<int>reps;for(int x=0;x<S;x++)if(qi[x]<0){int q=reps.size();reps.push_back(x);for(int w=0;w<S;w++)if(W>>w&1)qi[x^w]=q;}int Qc=reps.size(),L=1;for(int i=0;i<r;i++)L*=Qc;assert(L<=64);lift_count+=L;raw_lift_count+=uint64_t(L)*multiplier;unordered_map<string,vector<int>> hist;auto twist=[&](int z){array<int,S>shifts{};for(int i=0;i<r;i++){shifts[1<<i]=reps[z%Qc];z/=Qc;}for(int m=1;m<(1<<r);m++)if(m&(m-1))shifts[m]=shifts[m&-m]^shifts[m&(m-1)];return shifts;};
for(int z=0;z<L;z++){auto shifts=twist(z);string sig;sig.reserve(entries.size()*S);for(auto const&row:entries){array<uint8_t,S>rr{};int j=0;for(auto e:row)rr[j++]=qi[e.top^shifts[e.parity]];sort(rr.begin(),rr.begin()+j);for(int k=0;k<j;k++)sig.push_back(rr[k]);}
int canon=z;for(int s:stab){int v=0,mult=1;for(int g:gen){int b=fl[s][g],x=sign8[s][base[b]];assert(lo8[x]==g);int q=qi[hi8[x]^shifts[par[b]]^hi8[base[g]]];v+=mult*q;mult*=Qc;}canon=min(canon,v);}auto&bucket=hist[move(sig)];if(!bucket.empty())++comparisons;if(find(bucket.begin(),bucket.end(),canon)!=bucket.end())continue;
for(int other:bucket){++collision_count;int size=A.size()*__builtin_popcount(W);collision_sizes[size]++;auto g=ggens(A,W,base,par,shifts,gen);auto K=makegroup(A,W,base,par,twist(other));if(!signedpermeq(g,K)){++inequiv_count;inequiv_sizes[size]++;if(inequiv_count<=20){cout<<"INEQUIVALENT size="<<size<<" base="<<A.size()<<" twist="<<z<<" other="<<other<<" W="<<W<<endl;printgens(g);printgens(ggens(A,W,base,par,twist(other),gen));}}}bucket.push_back(canon);
}signature_count+=hist.size();}}
int main(){init();array<int,n>p{0,1,2,3,4};do{perms.push_back(p);}while(next_permutation(p.begin(),p.end()));enumerate();cout<<"base subgroups "<<groups.size()<<" extensions "<<extension_count<<"\n";assert(groups.size()==55989);auto spaces=subspaces();vector<uint8_t>visited(groups.size());for(int i=0;i<(int)groups.size();i++)if(!visited[i]){vector<int>orb{i};visited[i]=1;for(size_t j=0;j<orb.size();j++)for(int t=0;t<9;t++){Group g;for(int x:groups[orb[j]])g.push_back(aut[t][x]);sort(g.begin(),g.end());auto it=ids.find(enc(g));assert(it!=ids.end());int k=it->second;if(!visited[k]){visited[k]=1;orb.push_back(k);}}++orbit_count;test(groups[i],orb.size(),spaces);if(orbit_count%100==0)cerr<<"orbits "<<orbit_count<<" lifts "<<lift_count<<" weighted "<<raw_lift_count<<" collisions "<<collision_count<<" inequivalent "<<inequiv_count<<endl;}assert(count(visited.begin(),visited.end(),1)==(int)groups.size());assert(raw_lift_count==5980276);cout<<"PASS base orbits "<<orbit_count<<" baseW "<<baseW_count<<" lifts "<<lift_count<<" weighted all lifts "<<raw_lift_count<<" signatures "<<signature_count<<" duplicate comparisons "<<comparisons<<" sign collisions "<<collision_count<<" signed-perm inequivalent "<<inequiv_count<<"\n";cout<<"collision sizes";for(auto [k,v]:collision_sizes)cout<<" "<<k<<":"<<v;cout<<"\ninequiv sizes";for(auto [k,v]:inequiv_sizes)cout<<" "<<k<<":"<<v;cout<<endl;}
