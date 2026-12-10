#define main graded_main
#include "graded_order45.cpp"
#undef main
#include <tuple>
struct B {string w;vector<int> ex;int parent,r,a,sector;};
vector<Sector> read_sectors(string p){ifstream f(p);int N;f>>N;assert(f);vector<Sector> s(N);for(auto& a:s){f>>a.n>>a.c>>a.K>>a.w;a.H.resize(a.K+1);for(int& x:a.H)f>>x;a.p.assign(a.c,vector<int>(a.n));for(auto& v:a.p)for(int& x:v)f>>x;}assert(f);return s;}
int main(int argc,char**argv){assert(argc==3);int N=atoi(argv[1]);string path=argv[2];vector<B> prev{{"0",{0},-1,0,0,0}};for(int n=2;n<=N+2;n++){
    auto s=read_sectors(path+"/sectors"+to_string(n)+".dat");map<string,vector<int>> parents;for(int i=0;i<(int)prev.size();i++)parents[prev[i].w].push_back(i);
    vector<vector<B>> next(s.size());int maxa=0;uint64_t total=0;int maxc=0;
    #pragma omp parallel for schedule(dynamic,1) reduction(max:maxa,maxc) reduction(+:total)
    for(int si=0;si<(int)s.size();si++){
        auto& a=s[si];Order o(a);o.close();R3 rank(a.c);auto& ids=parents.at(a.w.substr(0,n-1));vector<vector<U>> v;
        for(int id:ids){vector<U> x(a.c,1);for(int i=0;i<a.c;i++)for(int j=0;j<n-1;j++)for(int k=0;k<prev[id].ex[j];k++)x[i]=o.mulsmall(x[i],3*a.p[i][j]);v.push_back(move(x));}
        int e=0;for(;e<=a.K&&rank.rank<a.c;e++)for(int i=0;i<(int)ids.size();i++){
            auto c=o.coord(v[i]);if(rank.insert(c)){auto ex=prev[ids[i]].ex;ex.push_back(e);next[si].push_back({a.w,move(ex),ids[i],a.w.back()-'0',e,si});}
            for(int j=0;j<a.c;j++)v[i][j]=o.mulsmall(v[i][j],3*a.p[j][n-1]);
        }assert(rank.rank==a.c);maxa=max(maxa,e-1);total+=a.c;maxc=max(maxc,a.c);
    }
    vector<B> cur;cur.reserve(total);for(auto& v:next)for(auto& b:v)cur.push_back(move(b));sort(cur.begin(),cur.end(),[](auto& a,auto& b){return tuple(a.parent/64,a.r,a.a,a.parent%64)<tuple(b.parent/64,b.r,b.a,b.parent%64);});
    ofstream f(path+"/plan"+to_string(n)+".dat");f<<prev.size()<<" "<<cur.size()<<" "<<s.size()<<"\n";for(auto& a:s)f<<a.w<<" "<<a.c<<"\n";for(auto& b:cur)f<<b.parent<<" "<<b.r<<" "<<b.a<<" "<<b.sector<<"\n";
    cout<<n<<" sectors="<<s.size()<<" size="<<total<<" maxc="<<maxc<<" maxa="<<maxa<<endl;prev=move(cur);
}}
