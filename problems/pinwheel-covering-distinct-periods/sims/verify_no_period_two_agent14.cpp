#ifdef NDEBUG
#error Assertions must remain enabled
#endif
#include <array>
#include <algorithm>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <unordered_map>
#include <vector>
#include <unordered_set>
#include <string>
#include <tuple>
using namespace std;
using A=array<int,21>;
using U=__uint128_t;
const long long L=232792560; // lcm(1,...,20) = 232792560
const long long NUM=115676,DEN=100000;
struct Hash { size_t operator()(U k)const {uint64_t a=k,b=k>>64;return a^(b*0x9e3779b97f4a7c15ULL+(a<<6)+(a>>2));}};
unordered_map<U,bool,Hash> memo;
long long pruned=0,hard=0,visited=0;
vector<A> residual;
long long dep[21]={}, failed[21]={};
U key(const A& a){U k=0;for(int p=1;p<=20;p++){assert(a[p]<32);k=(k<<5)|a[p];}return k;}
long long density(const A& a){long long s=0;for(int p=1;p<=20;p++)s+=a[p]*(L/p);return s;}
bool fit(const A& a,const vector<pair<int,int>>& pat){for(auto [p,x]:pat)if(a[p]<x)return false;return true;}
const vector<pair<vector<pair<int,int>>,int>> holes={{{{2,1},{3,1}},4},{{{3,2},{4,1}},6},{{{3,1},{5,3}},7},{{{4,1},{7,5}},9},{{{5,2},{7,4}},9},{{{2,1},{3,1},{5,1}},8},{{{2,1},{3,1},{5,1},{9,1}},16}};
bool foldable(const A& a, bool usememo=true){
    int n=0, teams=0,dyad=0;
    long long d=0;
    for(int p=1;p<=20;p++)if(a[p]){
        if(a[p]>=p)return true;
        n+=a[p];teams++; d+=a[p]*(L/p);
        int q=1;while(q<p)q*=2;dyad+=a[p]*(32/q);
    }
    if(d<L)return false;
    if(dyad>=32||teams<=2)return true;
    if(fit(a,{{3,1},{4,1},{5,2},{7,1}}))return true;
    U k=key(a);
    if(usememo){auto it=memo.find(k);if(it!=memo.end())return it->second;}
    auto done=[&](bool v){if(usememo&&memo.size()<3000000)memo.emplace(k,v);return v;};
    // Any team can reserve a balanced set; merge all equal compressed periods.
    for(int p=1;p<=20;p++)if(a[p]){
        A b{}; int u=p-a[p];for(int q=1;q<=20;q++)if(q!=p&&a[q]) b[(q*u+p-1)/p]+=a[q];
        if(foldable(b))return done(true);
    }
    // One-hole cyclic words verified independently by the Python certificate.
    for(auto& [pat,h]:holes)if(fit(a,pat)){
        A c=a,b{};for(auto[p,x]:pat)c[p]=0;
        for(int p=1;p<=20;p++)if(c[p])b[(p+h-1)/h]+=c[p];
        if(foldable(b))return done(true);
    }
    return done(false);
}
void print(const A& a){for(int p=1;p<=20;p++)for(int x=0;x<a[p];x++)cout<<p<<',';}
void dfs(A& a,int last,long long d,long long dp,int n){
    visited++;assert(n<=20);dep[n]++;
    if(visited%1000000==0)cerr<<"visited "<<visited<<" pruned "<<pruned<<" hard "<<hard<<" memo "<<memo.size()<<endl;
    if(d>=L&&foldable(a,false)){pruned++;return;}
    if(dp*DEN>=L*NUM){
        for(int p=3;p<20;p++)if(a[p]){int q=p+1+(p==9);if((dp-L/(p-(p>10))+L/(q-(q>10)))*DEN>=L*NUM)return;}
        hard++;failed[n]++;residual.push_back(a);return;}
    // p=10 can be replaced by 11 at same modified density, harder scheduling.
    for(int p=last;p<=20;p++)if(p!=10){
        ++a[p]; dfs(a,p,d+L/p,dp+L/(p-(p>10)),n+1); --a[p];
    }
}

unordered_map<U,bool,Hash> smemo;
bool split_solve(const A& a);
bool partition(A& b,A& c,int p,long long db,long long dc,int m){
    // b,c partition compressed agents, c initially all. b should cover one lane.
    if(db>=L&&dc>=(m-1)*L&&split_solve(b)){
        if(m==2)return split_solve(c);
        // Split remaining into m-1 lanes; all same compressed timeline.
        A d{};return partition(d,c,1,0,dc,m-1);
    }
    if(db>=L&&dc<(m-1)*L)return false;
    if(dc<(m-1)*L||p>20)return false;
    for(int q=p;q<=20;q++)if(c[q]){
        c[q]--;b[q]++;bool ok=partition(b,c,q,db+L/q,dc-L/q,m);b[q]--;c[q]++;if(ok)return true;
    }
    return false;
}
bool split_solve(const A& a){
    if(foldable(a))return true;
    long long d=density(a);if(d<L)return false;
    int n=0,maxp=0;for(int p=1;p<=20;p++)if(a[p]){n+=a[p];maxp=p;}
    if(n>=maxp)return true;
    U k=key(a);auto it=smemo.find(k);if(it!=smemo.end())return it->second;
    bool ok=false;
    for(int m=2;m<=min(n,maxp)&&!ok;m++){
        A b{};for(int p=1;p<=20;p++)if(a[p])b[(p+m-1)/m]+=a[p];
        long long db=density(b);if(db<m*L)continue;
        A c{};ok=partition(c,b,1,0,db,m);
    }
    if(smemo.size()<2000000)smemo.emplace(k,ok);return ok;
}

using State=array<unsigned char,20>;
U pack(const State&s,int n){U k=0;for(int i=0;i<n;i++)k=(k<<5)|s[i];return k;}
uint64_t rng=123456789; uint64_t next_rand(){rng^=rng<<13;rng^=rng>>7;rng^=rng<<17;return rng;}
struct CycleFinder{
 vector<int> p,begin,end;int n; vector<int> word;
 unordered_map<U,int,Hash> seen;
 CycleFinder(vector<int> a):p(a),n(a.size()){
    for(int i=0;i<n;){int j=i+1;while(j<n&&p[j]==p[i])j++;begin.push_back(i);end.push_back(j);i=j;}
 }
 // State is canonical: each team's timers are sorted in ascending order.
 // The timer is the number of slots before that agent becomes available.
 State step(State s,int t){int b=begin[t],e=end[t];assert(s[b]==0);
    for(int i=0;i<n;i++)if(s[i])s[i]--;
    for(int i=b;i<e-1;i++)s[i]=s[i+1];s[e-1]=p[b]-1;return s;
 }
 bool validate(const vector<int>& w){
    if(w.empty())return false;
    for(int t=0;t<(int)begin.size();t++){
       int a=p[begin[t]],x=end[t]-begin[t],h=w.size();
       for(int i=0;i<h;i++){int c=0;for(int j=0;j<a;j++)c+=w[(i+j)%h]==t;if(c>x)return false;}
    }return true;
 }
 bool greedy(int policy){
    State s{};seen.clear();word.clear();
    for(int j=0;j<1000;j++){
      U k=pack(s,n);auto [it,new_]=seen.emplace(k,j);if(!new_){word.erase(word.begin(),word.begin()+it->second);assert(validate(word));return true;}
      int t=-1;long long best=-1000000000; unsigned mask=allowed(s);
      for(int q=0;q<(int)begin.size();q++)if((mask>>q&1u)&&s[begin[q]]==0){
        int a=p[begin[q]],avail=0;for(int i=begin[q];i<end[q];i++)avail+=s[i]==0;
        int x=end[q]-begin[q];long long score;
        switch(policy){
          case 0:score=-a;break;
          case 1:score=a;break;
          case 2:score=100*avail/x;break;
          case 3:score=100*avail/x-a;break;
          case 4:score=100*avail/x+a;break;
          case 5:score=100*avail/a;break;
          case 6:score=100*avail/a+a;break;
          case 7:score=100*avail/a-a;break;
          default:score=(long long)(next_rand()%1000)+(policy%5-2)*a*20+100*avail/x;break;
        }
        if(t<0||score>best){t=q;best=score;}
      }
      if(t<0)return false;word.push_back(t);s=step(s,t);
    }
    return false;
 }

 // Necessary finite-window capacity: in H slots, the agent with timer z
 // can work at most max(0,1+floor((H-1-z)/p)) times. A state whose sum
 // falls short at any H cannot reach an infinite path. For a ready agent
 // selected now, compared with selecting no agent its next-state capacity
 // loses one exactly at H not divisible by its period.
 unsigned allowed(State s){
    const int H=60;int ev[H+1]={};
    for(int i=0;i<n;i++)for(int j=max(0,(int)s[i]-1)+1;j<=H;j+=p[i])ev[j]++;
    int c=0;unsigned mask=(1u<<begin.size())-1;
    for(int h=1;h<=H;h++){c+=ev[h];if(c<h)return 0;if(c==h)for(int t=0;t<(int)begin.size();t++)if(h%p[begin[t]])mask&=~(1u<<t);}
    return mask;
 }
 int nodes=0,limit=0;
 bool search(State s,int depth){
    if(++nodes>limit||depth>1500)return false;
    U k=pack(s,n);auto [it,new_]=seen.emplace(k,depth);
    if(!new_){if(it->second<0)return false;word.erase(word.begin(),word.begin()+it->second);assert(validate(word));return true;}
    vector<pair<int,int>> choices; unsigned mask=allowed(s);
    for(int q=0;q<(int)begin.size();q++)if((mask>>q&1u)&&s[begin[q]]==0){int a=p[begin[q]],x=end[q]-begin[q],av=0;for(int i=begin[q];i<end[q];i++)av+=s[i]==0;choices.push_back({100*av/x-a,q});}
    sort(choices.rbegin(),choices.rend());
    for(auto[score,t]:choices){word.push_back(t);if(search(step(s,t),depth+1))return true;word.pop_back();if(nodes>limit)break;}
    seen[k]=-1;return false;
 }
 bool solve(int cap){for(int i=0;i<32;i++)if(greedy(i))return true;seen.clear();word.clear();nodes=0;limit=cap;return search(State{},0);}
};

unordered_map<U,bool,Hash> hmemo;
int calls,call_limit,cycle_cap;
vector<int> plist(const A& a){vector<int> p;for(int q=1;q<=20;q++)for(int x=0;x<a[q];x++)p.push_back(q);return p;}
bool strong(const A& a);
bool strong_partition(A& b,A& c,int p,long long db,long long dc,int m){
    if(calls>call_limit||dc<(m-1)*L)return false;
    if(db>=L&&strong(b)){
        if(m==2){if(strong(c))return true;}
        else{A d{};if(strong_partition(d,c,1,0,dc,m-1))return true;}
    }
    for(int q=p;q<=20;q++)if(c[q]){
        c[q]--;b[q]++;bool ok=strong_partition(b,c,q,db+L/q,dc-L/q,m);b[q]--;c[q]++;if(ok)return true;
    }
    return false;
}
bool strong(const A& a){
    if(++calls>call_limit)return false;
    if(split_solve(a))return true;
    long long d=density(a);if(d<L)return false;
    U k=key(a);auto it=hmemo.find(k);if(it!=hmemo.end())return it->second;
    auto done=[&](bool v){if(hmemo.size()<3000000)hmemo.emplace(k,v);return v;};
    int n=0,maxp=0;for(int p=1;p<=20;p++)if(a[p]){n+=a[p];maxp=p;}
    if(n>=maxp)return done(true);
    // Try all equal-lane partitions with recursively certified subinstances.
    for(int m=2;m<=min(n,maxp);m++){
        A b{};for(int p=1;p<=20;p++)if(a[p])b[(p+m-1)/m]+=a[p];
        long long db=density(b);if(db<m*L)continue;
        A c{};if(strong_partition(c,b,1,0,db,m))return done(true);
    }
    // Try pair merges ordered by density gain; these always remove one agent.
    vector<tuple<long long,int,int>> pairs;
    for(int q=20;q>=2;q--)if(a[q])for(int p=q;p>=1;p--)if(a[p]>(p==q)){
        int r=min(p,(q+1)/2);long long dd=d-L/p-L/q+L/r;
        if(dd>=L)pairs.push_back({dd,p,q});
    }
    sort(pairs.rbegin(),pairs.rend());
    for(auto[dd,p,q]:pairs){int r=min(p,(q+1)/2);A b=a;b[p]--;b[q]--;b[r]++;if(strong(b))return done(true);if(calls>call_limit)return false;}
    // A positive exact cyclic schedule is checked by all team windows.
    CycleFinder cf(plist(a));if(cf.solve(cycle_cap))return done(true);
    return done(false);
}

// Verify the periodic kernels directly, independently of the Python base checker.
void check_word(const vector<pair<int,int>>& pat,const string& w,int holes){
    assert(count(w.begin(),w.end(),'R')==holes);
    for(char c:w)assert(c=='R'||(c>='A'&&c<'A'+(int)pat.size()));
    for(int t=0;t<(int)pat.size();t++){
        auto[p,x]=pat[t];for(int i=0;i<(int)w.size();i++){
            int c=0;for(int j=0;j<p;j++)c+=w[(i+j)%w.size()]=='A'+t;assert(c<=x);
        }
    }
}
void check_kernels(){
    vector<string> words={"RABA","RAABAA","RBABBAB","RBABBBABB","RBABABBAB","RABACABA","RABACABADABACABA"};
    assert(words.size()==holes.size());
    for(int i=0;i<(int)holes.size();i++){
        assert((int)words[i].size()==holes[i].second);check_word(holes[i].first,words[i],1);
    }
    check_word({{3,1},{4,1},{5,2},{7,1}},"BDCABCAC",0);
}
int main(){
    for(int p=1;p<=20;p++)assert(L%p==0);
    check_kernels();
    A a{};dfs(a,3,0,0,0);
    cout<<"ENUMERATION "<<visited<<" pruned "<<pruned<<" maximal residual "<<residual.size()<<endl;
    assert(visited==49202701 && pruned==17620088 && residual.size()==125065);
    for(int i=0;i<=20;i++)cout<<"depth "<<i<<' '<<dep[i]<<' '<<failed[i]<<endl;
    memo.clear();vector<A> next;
    for(auto& b:residual)if(!split_solve(b))next.push_back(b);
    cout<<"LANES accepted "<<residual.size()-next.size()<<" residual "<<next.size()<<endl;
    assert(next.size()==16663);residual.swap(next);next.clear();
    rng=123456789;
    for(auto& b:residual){CycleFinder cf(plist(b));if(!cf.solve(100000))next.push_back(b);}
    cout<<"CYCLES accepted "<<residual.size()-next.size()<<" residual "<<next.size()<<endl;
    assert(next.size()==1160);residual.swap(next);next.clear();
    memo.clear();smemo.clear();hmemo.clear();rng=123456789;
    call_limit=100000;cycle_cap=10000;
    for(auto& b:residual){calls=0;if(!strong(b))next.push_back(b);}
    cout<<"HYBRID accepted "<<residual.size()-next.size()<<" residual "<<next.size()<<endl;
    assert(next.empty());cout<<"PASS NO-PERIOD-TWO BOUNDED LEMMA"<<endl;
    return 0;
}
