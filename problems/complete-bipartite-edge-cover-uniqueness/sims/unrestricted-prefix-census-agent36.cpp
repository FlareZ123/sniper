// Exact finite enumeration for 5 <= q <= 9; no external dependencies.
#include <algorithm>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <numeric>
#include <tuple>
#include <vector>
using namespace std;
using Mask=uint64_t;
using Edge=pair<int,int>;
int pc(Mask x){return __builtin_popcountll(x);}
struct Count{long long assignments=0,degree_valid=0,pass3=0,pass4=0,pass5=0;};
int q,b,s,limit,depth,need3;vector<Edge> core,edges,bestEdges;
vector<int> d,cycles,paths,target;vector<tuple<int,int,int>> assigned;
Count cnt;long long bestCount;
vector<vector<int>> partitions(int sum,int minPart=1){
 if(sum==0)return {{}};vector<vector<int>> out;
 for(int x=minPart;x<=sum;++x)for(auto rest:partitions(sum-x,x)){rest.insert(rest.begin(),x);out.push_back(rest);}return out;
}
void shiftedDFS(const vector<Mask>& st,int at,Mask unionMask,int sign,vector<int>& f,int bound){
 for(int i=at;i<(int)st.size();++i){Mask v=unionMask|st[i];int z=pc(v);if(z>bound)continue;f[z]+=sign;shiftedDFS(st,i+1,v,-sign,f,bound);}
}
vector<int> coeff(const vector<Edge>& e,int N,int bound){
 vector<Mask> st(N);for(int i=0;i<(int)e.size();++i){auto [u,v]=e[i];st[u]|=Mask(1)<<i;st[v]|=Mask(1)<<i;}
 sort(st.begin(),st.end(),[](Mask a,Mask b){return pc(a)>pc(b);});
 vector<int> f(bound+1);f[0]=1;shiftedDFS(st,0,0,-1,f,bound);return f;
}
void record(int k){
 if(k>depth){depth=k;bestCount=0;bestEdges=edges;}
 if(k==depth){++bestCount;if(bestEdges.empty())bestEdges=edges;}
}
void build(){
 edges=core;int a=b;
 for(int len:cycles){int st=a;for(int j=0;j<len;++j)edges.emplace_back(st+j,st+(j+1)%len);a+=len;}
 for(auto [r,u,v]:assigned){edges.emplace_back(u,a);for(int j=0;j<r-1;++j)edges.emplace_back(a+j,a+j+1);edges.emplace_back(a+r-1,v);a+=r;}
 assert(a==b+q&&(int)edges.size()==2*q);
}
void evaluate(){
 cnt.assignments++;
 int n3=count(d.begin(),d.end(),3),n4=count(d.begin(),d.end(),4);
 if(*min_element(d.begin(),d.end())<3)return;cnt.degree_valid++;
 if(b==2&&s==0)return;
 int c3=count(cycles.begin(),cycles.end(),3);
 if(s-c3-n3!=target[3]){if(depth<=3){build();record(3);}return;}cnt.pass3++;
 int h=0,P=0,T=0,c4=count(cycles.begin(),cycles.end(),4);
 for(int len:cycles)if(len>=4)P+=len;
 for(auto [r,u,v]:assigned){h+=(d[u]==3)+(d[v]==3);P+=max(0,r-2);if(r==2&&u==v&&d[u]==3)T++;}
 int f4=q*(q-1)/2-s-n4+h-P-T+c4;
 if(f4!=target[4]){if(depth<=4){build();record(4);}return;}cnt.pass4++;
 build();auto f=coeff(edges,b+q,limit);assert(f[3]==target[3]&&f[4]==target[4]);
 int k=0;while(k<=limit&&f[k]==target[k])++k;
 if(k>5)cnt.pass5++;
 if(k>limit){auto full=coeff(edges,b+q,2*q);vector<Edge> K;for(int i=0;i<q;++i){K.emplace_back(0,i+2);K.emplace_back(1,i+2);}auto ref=coeff(K,q+2,2*q);k=0;while(k<=2*q&&full[k]==ref[k])++k;}
 record(k);
}
void assign(int at,int start){
 if(at==(int)paths.size()){evaluate();return;}
 int remain=2*((int)paths.size()-at),potential3=0,minExtra=0;
 for(int x:d){potential3+=(x<=3);minExtra+=max(0,4-x);}
 if(potential3<need3||minExtra-need3>remain)return;
 int r=paths[at];vector<Edge> pairs;for(int u=0;u<b;++u)for(int v=u+(r==1);v<b;++v)pairs.emplace_back(u,v);
 for(int i=start;i<(int)pairs.size();++i){auto[u,v]=pairs[i];d[u]++;d[v]++;assigned.emplace_back(r,u,v);
  assign(at+1,at+1<(int)paths.size()&&paths[at+1]==r?i:0);assigned.pop_back();d[u]--;d[v]--;
 }
}
void cyclePartitions(int rem,int minlen){
 int np=q-s;if(np<0)return;
 int c3=count(cycles.begin(),cycles.end(),3);need3=s-c3-target[3];
 if(need3>=0&&need3<=b&&4*b-need3<=2*q){
  if(np==0){if(rem==0){paths.clear();assign(0,0);}}
  else for(auto extras:partitions(rem)){if((int)extras.size()>np)continue;paths.assign(np-extras.size(),1);for(int x:extras)paths.push_back(x+1);sort(paths.begin(),paths.end(),greater<int>());assign(0,0);}
 }
 for(int len=minlen;len<=rem;++len){cycles.push_back(len);cyclePartitions(rem-len,len);cycles.pop_back();}
}
vector<Mask> coreRepresentatives(int B){
 vector<Edge> pairList;int ix[8][8]={};for(int u=0;u<B;++u)for(int v=u+1;v<B;++v){ix[u][v]=ix[v][u]=pairList.size();pairList.emplace_back(u,v);}
 int L=pairList.size();vector<unsigned char> seen(1ULL<<L,0);vector<Mask> reps;vector<int> p(B);
 for(Mask mask=0;mask<seen.size();++mask){if(seen[mask])continue;reps.push_back(mask);iota(p.begin(),p.end(),0);
  do{Mask other=0;for(int i=0;i<L;++i)if(mask>>i&1){auto[u,v]=pairList[i];other|=Mask(1)<<ix[p[u]][p[v]];}seen[other]=1;}while(next_permutation(p.begin(),p.end()));
 }
 return reps;
}
int main(int argc,char**argv){
 if(argc!=2){cerr<<"usage census q (5<=q<=9)\n";return 1;}q=stoi(argv[1]);assert(q>=5&&q<=9);limit=q+1;
 vector<Edge> K;for(int i=0;i<q;++i){K.emplace_back(0,i+2);K.emplace_back(1,i+2);}target=coeff(K,q+2,limit);depth=0;bestCount=0;
 for(b=1;b<=2*q/3;++b){auto reps=coreRepresentatives(b);for(Mask mask:reps){core.clear();int bit=0;for(int u=0;u<b;++u)for(int v=u+1;v<b;++v,++bit)if(mask>>bit&1)core.emplace_back(u,v);s=core.size();if(s>q)continue;
  d.assign(b,0);for(auto[u,v]:core){d[u]++;d[v]++;}cycles.clear();cyclePartitions(s,3);
 }}
 assert(depth>=4&&depth<=2*q);cout<<"q="<<q<<" assignments="<<cnt.assignments<<" degree_valid="<<cnt.degree_valid<<" pass3="<<cnt.pass3<<" pass4="<<cnt.pass4<<" pass5="<<cnt.pass5<<" maximum_first_mismatch="<<depth<<" (labeled endpoint assignments="<<bestCount<<")\n";
 for(auto[u,v]:bestEdges)cout<<u<<"-"<<v<<" ";cout<<"\n";
}
