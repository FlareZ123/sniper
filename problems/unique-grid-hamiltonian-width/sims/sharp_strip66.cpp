// Sharp full-column uniqueness threshold with abstract noncrossing exteriors.
#define main grid_exact_main
#include "grid_exact66.cpp"
#undef main
#include <map>
struct StripMax {
 int m,S,full;Graph g;
 vector<vector<Tr>> adj;
 vector<vector<int>> comp;
 vector<int> charge;
 StripMax(int m):m(m),full((1<<m)-1),g(m){
    g.states();g.local_patterns(0,false);g.transitions();S=g.S;adj.resize(S);comp.resize(S);charge.resize(S);
    map<int,vector<int>> bymask;
    for(int i=1;i<S;i++){
       int mask=0;for(int j=0;j<m;j++)if(g.st[i][j]>=0){mask|=1<<j;charge[i]+=j%2?-1:1;}
       if(i>1)bymask[mask].push_back(i);
       for(auto tr:g.trans[i])if(tr.mask==full)adj[i].push_back(tr);
    }
    for(auto&[mask,a]:bymask)for(int p:a)for(int q:a){
       int first=__builtin_ctz(unsigned(mask));int seen=0;vector<int> todo{first};seen|=1<<first;
       for(size_t j=0;j<todo.size();j++)for(int x:{g.st[p][todo[j]],g.st[q][todo[j]]})if(!(seen>>x&1))seen|=1<<x,todo.push_back(x);
       if(seen==mask)comp[p].push_back(q);
    }
 }
 pair<int,int> from(int p,int limit){
    vector<uint8_t> v(S),w(S),right(S);v[p]=1;vector<int> active{p},next,rt;
    int last=0,lastq=-1;
    for(int ell=1;ell<=limit;ell++){
       next.clear();
       for(int a:active)for(auto tr:adj[a]){
          int b=tr.dest;if(!w[b])next.push_back(b);w[b]=min(2,int(w[b])+v[a]*tr.count);
       }
       for(int a:active)v[a]=0;
       v.swap(w);active.swap(next);
       bool any=false;for(int a:active)if(v[a]==1){any=true;break;}if(!any)break;
       int q=-1;
       if(v[0]==1)q=1; // empty exterior at right
       else {
          rt.clear();for(int a:active)for(int b:comp[a]){if(!right[b])rt.push_back(b);right[b]=min(2,int(right[b])+v[a]);}
          for(int b:rt){if(right[b]==1&&(q<0||b<q))q=b;right[b]=0;}
       }
       if(q<0)break;
       last=ell;lastq=q;
    }
    return {last,lastq};
 }
 void run(){
    vector<pair<int,int>> ans(S,{-1,-1});
    #pragma omp parallel for schedule(dynamic,8)
    for(int i=1;i<S;i++){
       // Exceptional extreme states have a deterministic indefinitely long strip.
       if(m%4==0&&abs(charge[i])==m/2)continue;
       ans[i]=from(i,m+4);
    }
    int mx=0,p=-1,q=-1;map<int,int> hist,byh;
    for(int i=1;i<S;i++)if(ans[i].first>=0){hist[ans[i].first]++;byh[abs((m%2)-charge[i])]=max(byh[abs((m%2)-charge[i])],ans[i].first);if(ans[i].first>mx){mx=ans[i].first;p=i;q=ans[i].second;}}
    assert(mx<m+4);
    cout<<"m="<<m<<" max_unique_run="<<mx<<" D="<<mx+1<<" histogram=";for(auto [d,c]:hist)cout<<d<<":"<<c<<",";cout<<" byh=";for(auto [h,d]:byh)cout<<h<<":"<<d<<",";cout<<"\n";
    if(p>=0){cout<<"  witness P=";for(int j:g.st[p])cout<<j+1<<",";cout<<" Q=";for(int j:g.st[q])cout<<j+1<<",";cout<<"\n";}
 }
};
int main(int argc,char**argv){for(int i=1;i<argc;i++){int m=atoi(argv[i]);assert(m>=3&&m<=13);StripMax(m).run();}}
