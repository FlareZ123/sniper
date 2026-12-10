// Exact binary completion of one fixed color class. No external solver.
#include <algorithm>
#include <array>
#include <cassert>
#include <chrono>
#include <cstdint>
#include <cstdlib>
#include <fstream>
#include <iostream>
#include <map>
#include <numeric>
#include <sstream>
#include <vector>
using namespace std;using View=array<int,3>;using Seat=array<int,5>;
struct Solver{
 int n,nlocal;vector<vector<int>> clauses,watch;vector<int> unit,trail;vector<signed char> val,phase;vector<double> activity;int q=0;uint64_t nodes=0,cap;bool aborted=false;
 Solver(int n,int nl,uint64_t cap):n(n),nlocal(nl),watch(2*n),val(n+1),phase(n+1,-1),activity(n+1),cap(cap){}
 int ix(int l){return 2*(abs(l)-1)+(l<0);}int value(int l){return l>0?val[l]:-val[-l];}
 bool assign(int l){if(value(l))return value(l)>0;val[abs(l)]=l>0?1:-1;trail.push_back(l);return true;}
 void add(vector<int> a){sort(a.begin(),a.end());a.erase(unique(a.begin(),a.end()),a.end());for(int l:a)if(binary_search(a.begin(),a.end(),-l))return;assert(!a.empty());for(int l:a)activity[abs(l)]+=1.0/(a.size()*a.size());if(a.size()==1){unit.push_back(a[0]);return;}int i=clauses.size();watch[ix(a[0])].push_back(i);watch[ix(a[1])].push_back(i);clauses.push_back(move(a));}
 bool prop(){while(q<(int)trail.size()){int l=-trail[q++];auto &ws=watch[ix(l)];size_t i=0;while(i<ws.size()){int id=ws[i];auto &a=clauses[id];if(a[0]!=l)swap(a[0],a[1]);assert(a[0]==l);if(value(a[1])>0){i++;continue;}bool moved=false;for(size_t k=2;k<a.size();k++)if(value(a[k])>=0){swap(a[0],a[k]);watch[ix(a[0])].push_back(id);ws[i]=ws.back();ws.pop_back();moved=true;break;}if(moved)continue;if(!assign(a[1])){for(int z:a)activity[abs(z)]+=8.0;return false;}i++;}}return true;}
 void undo(int mark){for(int i=mark;i<(int)trail.size();i++){int v=abs(trail[i]);phase[v]=val[v];val[v]=0;}trail.resize(mark);q=mark;}
 bool dfs(){nodes++;if(cap&&nodes>cap){aborted=true;return false;}if(!prop())return false;int best=0;double score=-1;for(int v=1;v<=n;v++)if(!val[v]){double s=activity[v]*(v<=nlocal?2.0:1.0);if(s>score){best=v;score=s;}}if(!best)return true;int mark=trail.size(),first=best*phase[best];for(int l:{first,-first}){assert(assign(l));if(dfs())return true;undo(mark);if(aborted)return false;}return false;}
 bool solve(){for(int l:unit)if(!assign(l))return false;return dfs();}
};
vector<array<int,5>> V;vector<vector<int>> inc(100);vector<pair<int,int>> conflicts;
void init(){Seat p={0,1,2,3,4};vector<array<View,5>> raw;map<View,int> id;do{array<View,5>a;for(int j=0;j<5;j++){a[j]={j?p[j-1]:5,p[j],j<4?p[j+1]:5};id.emplace(a[j],0);}raw.push_back(a);}while(next_permutation(p.begin(),p.end()));int n=0;for(auto &[v,i]:id)i=n++;assert(n==100);for(auto a:raw){array<int,5>s;for(int j=0;j<5;j++){s[j]=id[a[j]];inc[s[j]].push_back(V.size());}V.push_back(s);}for(int i=0;i<120;i++)for(int j=i+1;j<120;j++){bool same=false;for(int x:V[i])for(int y:V[j])same|=x==y;if(same)conflicts.push_back({i,j});}assert(conflicts.size()==1260);}
void combos(const vector<int>&s,int k,int i,vector<int>&sub,const auto& f){if(!k){f(sub);return;}for(int j=i;j+k<=(int)s.size();j++){sub.push_back(s[j]);combos(s,k-1,j+1,sub,f);sub.pop_back();}}
struct Result{int status;uint64_t nodes;};
Result complete(const vector<int>&C,uint64_t cap){bool used[100]={};for(int x:C){assert(x>=0&&x<100&&!used[x]);used[x]=true;}int var[100]={},n=0;for(int x=0;x<100;x++)if(!used[x])var[x]=++n;int nl=n;array<vector<int>,120>S;array<int,120>k;int H[120][6]={};for(int i=0;i<120;i++){for(int x:V[i])if(!used[x])S[i].push_back(var[x]);sort(S[i].begin(),S[i].end());k[i]=5-S[i].size();for(int j=0;j<=(int)S[i].size();j++)H[i][j]=++n;}Solver solver(n,nl,cap);auto add=[&](vector<int>a){solver.add(move(a));};auto one=[&](vector<int> a){add(a);for(int i=0;i<(int)a.size();i++)for(int j=i+1;j<(int)a.size();j++)add({-a[i],-a[j]});};
 for(int i=0;i<120;i++){vector<int> hs,sub;int m=S[i].size();for(int j=0;j<=m;j++){int h=H[i][j];hs.push_back(h);combos(S[i],j+1,0,sub,[&](auto v){vector<int>a={-h};for(int x:v)a.push_back(-x);add(a);});combos(S[i],m-j+1,0,sub,[&](auto v){vector<int>a={-h};for(int x:v)a.push_back(x);add(a);});}one(hs);}
 for(auto [i,j]:conflicts)if(k[i]==k[j]){for(int a=0;a<=5-k[i];a++)add({-H[i][a],-H[j][a]});vector<int>a,b;set_difference(S[i].begin(),S[i].end(),S[j].begin(),S[j].end(),back_inserter(a));set_difference(S[j].begin(),S[j].end(),S[i].begin(),S[i].end(),back_inserter(b));assert(a.size()==b.size());int m=a.size();if(!m)return {0,0};if(m<=2){for(int x=0;x<(1<<m);x++)for(int y=0;y<(1<<m);y++)if(__builtin_popcount(x)==__builtin_popcount(y)){vector<int>cl;for(int t=0;t<m;t++){cl.push_back((x>>t&1)?-a[t]:a[t]);cl.push_back((y>>t&1)?-b[t]:b[t]);}add(cl);}}}
 for(int v=0;v<100;v++){array<vector<int>,5>groups;for(int i:inc[v]){int r=k[i]-used[v];assert(r>=0&&r<=4);groups[r].push_back(i);}for(int r=0;r<5;r++){auto& L=groups[r];if(L.size()>5-r)return {0,0};int m=5-r;int z=m-L.size()+1;if(L.size()<2)continue; // all-different pigeonhole clauses; saturation is z=1
   for(int mask=0;mask<(1<<m);mask++)if(__builtin_popcount(mask)==z){if(used[v]){vector<int>b;for(int i:L)for(int a=0;a<m;a++)if(mask>>a&1)b.push_back(H[i][a]);add(b);}else{vector<int>b={var[v]},c={-var[v]};for(int i:L)for(int a=0;a<m;a++)if(mask>>a&1){b.push_back(H[i][a]);c.push_back(H[i][a+1]);}add(b);add(c);}}
 }}
 add({-1});bool sat=solver.solve();if(sat){array<int,120>h;for(int i=0;i<120;i++){h[i]=0;for(int x:S[i])h[i]+=solver.val[x]>0;}for(auto [i,j]:conflicts)assert(k[i]!=k[j]||h[i]!=h[j]);cerr<<"WITNESS ";for(int x=0;x<100;x++)cerr<<(used[x]?2:(solver.val[var[x]]>0));cerr<<"\n";}return {sat?1:solver.aborted?2:0,solver.nodes};}
int main(int argc,char**argv){assert(argc>=4);init();ifstream f(argv[1]);assert(f);int lo=atoi(argv[2]),hi=atoi(argv[3]);uint64_t cap=argc>4?strtoull(argv[4],nullptr,10):0;string line;uint64_t total=0;int done=0,unknown=0;auto start=chrono::steady_clock::now();for(int i=0;getline(f,line);i++){if(i<lo)continue;if(i>=hi)break;istringstream ss(line);vector<int>C;int x;while(ss>>x)C.push_back(x);assert(C.size()>=8);auto [status,nodes]=complete(C,cap);cout<<i<<" "<<(status==1?"SAT":status==2?"UNKNOWN":"UNSAT")<<" "<<nodes<<"\n"<<flush;total+=nodes;done++;unknown+=status==2;if(status==1)return 1;}assert(done==hi-lo);cout<<"DONE "<<done<<" unknown "<<unknown<<" nodes "<<total<<" seconds "<<chrono::duration<double>(chrono::steady_clock::now()-start).count()<<"\n";return unknown?2:0;}
