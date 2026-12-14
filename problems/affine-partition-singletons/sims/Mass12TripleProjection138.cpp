#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <map>
#include <set>
#include <unordered_map>
#include <vector>
using namespace std;
constexpr int p=17;using T=array<int,3>;
int mod(int x){x%=p;return x<0?x+p:x;}
int id(int x,int y){return mod(x)*p+mod(y);}int add(int a,int b){return id(a/p+b/p,a%p+b%p);}int neg(int a){return id(-a/p,-(a%p));}
int lin(int a,int d){return d==17?a/p:mod(a%p-d*(a/p));}
int encode(T a,int base){sort(a.begin(),a.end());return (a[0]*base+a[1])*base+a[2];}
int perm[6][3]={{0,1,2},{0,2,1},{1,0,2},{1,2,0},{2,0,1},{2,1,0}};
vector<T> ts;unordered_map<int,int> ids;vector<int> by[18][4913];
int inv[17];long long tested_masks=0,cubic_families=0;int maxgroup=0;
// A,B,C centered, C not equal to any matched sum. Match assignments at s=1.
void test(T A,T B,T C,unsigned mask){
 vector<int> dirs;for(int d=0;d<18;d++)if(mask>>d&1)dirs.push_back(d);
 vector<int> choices[18];
 for(int d:dirs){int want=encode({lin(C[0],d),lin(C[1],d),lin(C[2],d)},17);bool seen[17]={};for(int sig=0;sig<6;sig++){T vals;int u=0;for(int i=0;i<3;i++){int a=lin(A[i],d),b=lin(B[perm[sig][i]],d);vals[i]=mod(a+b);u=mod(u+a*a*b);}if(encode(vals,17)==want&&!seen[u]){seen[u]=1;choices[d].push_back(u);}}assert(!choices[d].empty());}
 vector<unsigned> masks;if(dirs.size()==7)masks.push_back(mask);else{assert(dirs.size()==8);masks.push_back(mask);for(int d:dirs)masks.push_back(mask^(1u<<d));}
 for(unsigned M:masks){++tested_masks;vector<int>D;for(int d:dirs)if(M>>d&1)D.push_back(d);vector<int> base;for(int d:D)if(d<17)base.push_back(d);sort(base.begin(),base.end(),[&](int a,int b){return choices[a].size()<choices[b].size();});base.resize(4);
 int weights[18][4]={};for(int d:D)for(int j=0;j<4;j++){int den=1,num=1;for(int k=0;k<4;k++)if(k!=j){den=mod(den*(base[j]-base[k]));if(d<17)num=mod(num*(d-base[k]));}weights[d][j]=mod((d==17?-1:num)*inv[den]);}
 for(int a:choices[base[0]])for(int b:choices[base[1]])for(int c:choices[base[2]])for(int e:choices[base[3]]){int uv[4]={a,b,c,e};bool ok=true;for(int d:D){int u=0;for(int j=0;j<4;j++)u+=weights[d][j]*uv[j];u%=17;if(find(choices[d].begin(),choices[d].end(),u)==choices[d].end()){ok=false;break;}}if(ok)++cubic_families;}
 }
}
int main(){for(int i=1;i<17;i++)for(int j=1;j<17;j++)if(i*j%17==1)inv[i]=j;for(int a=0;a<289;a++)for(int b=a;b<289;b++){int c=neg(add(a,b));if(c<b)continue;int i=ts.size();ts.push_back({a,b,c});ids[encode({a,b,c},289)]=i;for(int d=0;d<18;d++)by[d][encode({lin(a,d),lin(b,d),lin(c,d)},17)].push_back(i);}
 cerr<<"triples="<<ts.size()<<"\n";vector<T> As;As.push_back({id(1,0),id(0,1),id(-1,-1)});set<int> seen;for(int a=0;a<17;a++)for(int b=a;b<17;b++){int c=mod(-a-b);if(c<b)continue;T x={a,b,c};int key=encode(x,17);if(seen.count(key))continue;for(int k=1;k<17;k++)seen.insert(encode({mod(k*a),mod(k*b),mod(k*c)},17));As.push_back({id(a,0),id(b,0),id(c,0)});}
 cerr<<"A classes="<<As.size()<<"\n";vector<unsigned> masks(ts.size());long long total=0;map<int,long long> hist;int ai=0;for(T A:As){long long n=0;int mx=0;map<int,long long> h;for(int bi=0;bi<(int)ts.size();bi++){fill(masks.begin(),masks.end(),0);T B=ts[bi];T cand[6];int candids[6];map<T,set<T>> groups;for(int s=0;s<6;s++){T q{},match{};for(int i=0;i<3;i++){int a=A[i],b=B[perm[s][i]],ax=a/17,ay=a%17,bx=b/17,by=b%17;q[0]=mod(q[0]+ax*bx);q[1]=mod(q[1]+ay*by);q[2]=mod(q[2]+ax*by+ay*bx);match[i]=a*289+b;}sort(match.begin(),match.end());groups[q].insert(match);maxgroup=max(maxgroup,(int)groups[q].size());for(int i=0;i<3;i++)cand[s][i]=add(A[i],B[perm[s][i]]);candids[s]=ids.at(encode(cand[s],289));}
 for(int d=0;d<18;d++){int values[6];for(int s=0;s<6;s++)values[s]=encode({lin(cand[s][0],d),lin(cand[s][1],d),lin(cand[s][2],d)},17);sort(values,values+6);int last=-1;unsigned bit=1u<<d;for(int s:values){if(s==last)continue;last=s;for(int ci:by[d][s])masks[ci]|=bit;}}
 for(int ci:candids)masks[ci]=0;for(int ci=0;ci<(int)ts.size();ci++){int k=__builtin_popcount(masks[ci]);mx=max(mx,k);if(k>=7){n++;h[k]++;hist[k]++;test(A,B,ts[ci],masks[ci]);}}}cerr<<"ai="<<ai++<<" A="<<A[0]<<","<<A[1]<<","<<A[2]<<" max="<<mx<<" n="<<n<<" hist=";for(auto [k,v]:h)cerr<<k<<":"<<v<<" ";cerr<<"\n";total+=n;}cerr<<"total="<<total<<" hist=";for(auto [k,v]:hist)cerr<<k<<":"<<v<<" ";cerr<<"\n";cerr<<"tested_masks="<<tested_masks<<" cubic_families="<<cubic_families<<" max_second_tensor_group="<<maxgroup<<"\n";assert(ts.size()==14065&&As.size()==6&&total==73974&&tested_masks==84102&&cubic_families==0&&maxgroup==2);}
