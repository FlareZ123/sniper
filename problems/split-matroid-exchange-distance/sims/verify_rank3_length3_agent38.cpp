#include <algorithm>
#include <array>
#include <tuple>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <queue>
#include <set>
#include <unordered_map>
#include <unordered_set>
#include <vector>
using namespace std;
using Mask=uint16_t;
using State=array<Mask,3>;
using Lines=vector<Mask>;
struct Constraints { vector<Mask> classes, lines; bool operator<(Constraints const& b)const{return tie(classes,lines)<tie(b.classes,b.lines);} };
constexpr Mask FULL=511;
vector<State> states;
vector<vector<int>> edges;
unordered_map<int,int> idx;
int key(State s){return s[0]|(s[1]<<9);}
int bc(Mask m){return __builtin_popcount(m);}
State src={7,56,448};
vector<int> goalDist;
int goal,origin;
vector<Mask> required;
uint64_t nodes;
unordered_set<string> seen;
string linekey(Constraints const& c){string s;for(auto l:c.classes){s.push_back(l&255);s.push_back(l>>8);}s.push_back(0);s.push_back(0);for(auto l:c.lines){s.push_back(l&255);s.push_back(l>>8);}return s;}
int nclasses(Mask t,Constraints const& c){int n=0;for(auto m:c.classes)n+=bool(m&t);return n;}
bool forbidden(Mask t,Constraints const& c){if(nclasses(t,c)<3)return true;for(auto l:c.lines)if((l&t)==t)return true;return false;}
void join(Constraints& c,Mask a,Mask b){
    c.classes.erase(find(c.classes.begin(),c.classes.end(),a));c.classes.erase(find(c.classes.begin(),c.classes.end(),b));c.classes.push_back(a|b);
}
void normalize(Constraints c,vector<Constraints>& out){
    for(auto &l:c.lines){for(auto m:c.classes)if(l&m)l|=m;}
    for(size_t i=0;i<c.lines.size();){if(nclasses(c.lines[i],c)<3)c.lines.erase(c.lines.begin()+i);else i++;}
    for(auto b:required)if(forbidden(b,c))return;
    for(size_t i=0;i<c.lines.size();i++)for(size_t j=i+1;j<c.lines.size();j++)if(nclasses(c.lines[i]&c.lines[j],c)>=2){
        // The common points may become parallel in a completion. In that case
        // merge their classes; otherwise two independent common points force
        // the union to have rank at most two. Both alternatives are necessary.
        vector<Mask> common;for(auto x:c.classes)if(x&c.lines[i]&c.lines[j])common.push_back(x);
        assert(common.size()>=2);
        {auto d=c;join(d,common[0],common[1]);normalize(move(d),out);}
        c.lines[i]|=c.lines[j];c.lines.erase(c.lines.begin()+j);normalize(move(c),out);return;
    }
    sort(c.classes.begin(),c.classes.end());sort(c.lines.begin(),c.lines.end());out.push_back(move(c));
}
vector<Constraints> extend(Constraints const& old,Mask t){
    assert(!forbidden(t,old));vector<Constraints> out;
    {Constraints c=old;c.lines.push_back(t);normalize(move(c),out);}
    vector<Mask> ps;for(auto m:old.classes)if(m&t)ps.push_back(m);assert(ps.size()==3);
    for(int i=0;i<3;i++)for(int j=i+1;j<3;j++){Constraints c=old;join(c,ps[i],ps[j]);normalize(move(c),out);}
    sort(out.begin(),out.end());out.erase(unique(out.begin(),out.end(),[](auto const& a,auto const& b){return !(a<b)&&!(b<a);}),out.end());return out;
}
void setup(){
 for(Mask a=0;a<=FULL;a++)if(bc(a)==3)for(Mask b=0;b<=FULL;b++)if(!(a&b)&&bc(b)==3){State s={a,b,Mask(FULL^a^b)};idx[key(s)]=states.size();states.push_back(s);}
 edges.resize(states.size());
 for(int n=0;n<(int)states.size();n++){auto s=states[n];for(int i=0;i<3;i++)for(int j=i+1;j<3;j++)for(Mask x=1;x<=FULL;x<<=1)if(x&s[i])for(Mask y=1;y<=FULL;y<<=1)if(y&s[j]){auto t=s;t[i]^=x|y;t[j]^=x|y;edges[n].push_back(idx.at(key(t)));}}
 origin=idx.at(key(src));
}
void setupGoal(int g){goal=g;goalDist.assign(states.size(),-1);queue<int> q;q.push(goal);goalDist[goal]=0;while(!q.empty()){auto u=q.front();q.pop();for(auto v:edges[u])if(goalDist[v]<0){goalDist[v]=goalDist[u]+1;q.push(v);}}
 required.assign(src.begin(),src.end());required.insert(required.end(),states[g].begin(),states[g].end());}
// DP over path length 0..6, minimizing number of potentially forbidden intermediate rows (with multiplicity).
// If no path exists at all, counterexample. Otherwise, recover one path, and branch on each new line that could forbid it.
vector<int> findpath(Constraints const& ls,vector<vector<Constraints>>& ext){
 array<int,512> status;status.fill(-1);ext.resize(512);
 for(Mask t=0;t<=FULL;t++)if(bc(t)==3){if(forbidden(t,ls))status[t]=-2;else {ext[t]=extend(ls,t);status[t]=ext[t].size();}}
 vector<int> cost(states.size());for(int i=0;i<(int)states.size();i++){auto s=states[i];int c=0;for(auto t:s){if(status[t]==-2){c=-1;break;}c+=status[t];}cost[i]=c;}
 constexpr int INF=100000;
 vector<vector<int>> dp(7,vector<int>(states.size(),INF)),pred(7,vector<int>(states.size(),-1));dp[0][origin]=0;
 int best=INF,bst=-1;
 for(int l=1;l<=6;l++){for(int u=0;u<(int)states.size();u++)if(dp[l-1][u]!=INF)for(auto v:edges[u])if(cost[v]>=0&&goalDist[v]<=6-l){int c=dp[l-1][u]+cost[v];if(c<dp[l][v]){dp[l][v]=c;pred[l][v]=u;}}
 if(dp[l][goal]<best){best=dp[l][goal];bst=l;}if(best==0)break;}
 if(bst<0)return {};
 vector<int> path;int u=goal;for(int l=bst;l>0;l--){path.push_back(u);u=pred[l][u];}assert(u==origin);path.push_back(origin);reverse(path.begin(),path.end());return path;
}
bool solve(Constraints const& ls){if(!seen.insert(linekey(ls)).second)return true;nodes++;
 vector<vector<Constraints>> ext;auto p=findpath(ls,ext);if(p.empty()){cerr<<"COUNTEREXAMPLE goal ";for(auto t:states[goal])cerr<<t<<",";cerr<<" lines ";for(auto l:ls.lines)cerr<<l<<",";cerr<<" classes ";for(auto c:ls.classes)cerr<<c<<",";cerr<<endl;return false;}
 set<Constraints> opts;for(auto u:p)for(auto t:states[u])for(auto const& c:ext[t])opts.insert(c);
 for(auto const& l:opts)if(!solve(l))return false;
 return true;
}
array<int,9> canonical(State s){array<int,9> a,best;for(int i=0;i<3;i++)for(int j=0;j<3;j++)a[3*i+j]=bc(src[i]&s[j]);best=a;array<int,3> p={0,1,2};do{array<int,9>b;for(int i=0;i<3;i++)for(int j=0;j<3;j++)b[3*i+j]=a[3*p[i]+p[j]];best=min(best,b);}while(next_permutation(p.begin(),p.end()));return best;}
int main(){setup();assert(states.size()==1680);set<array<int,9>> types;uint64_t total=0;for(int g=0;g<(int)states.size();g++){auto typ=canonical(states[g]);if(!types.insert(typ).second||g==origin)continue;setupGoal(g);nodes=0;seen.clear();if(!solve({{1,2,4,8,16,32,64,128,256},{}}))return 1;total+=nodes;cout<<"PASS type ";for(auto x:typ)cout<<x;cout<<" nodes "<<nodes<<" uniform-distance "<<goalDist[origin]<<endl;}cout<<"PASS all "<<types.size()<<" types, "<<total<<" nontrivial nodes"<<endl;}
