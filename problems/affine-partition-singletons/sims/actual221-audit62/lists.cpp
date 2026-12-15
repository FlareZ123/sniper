// Independent exact list recovery. Input: target, count, then (time,quota) pairs.
#include <bits/stdc++.h>
using namespace std;
using U=uint64_t;
int pc(U x){return __builtin_popcountll(x);}
int mod(int x){x%=17;return x<0?x+17:x;}
using Set=array<int,4>;
vector<Set> reps(bool affine){
    vector<Set> out;
    for(int a=0;a<17;a++)for(int b=a+1;b<17;b++)
    for(int c=b+1;c<17;c++)for(int d=c+1;d<17;d++){
        Set s={a,b,c,d};unsigned mask=(1u<<a)|(1u<<b)|(1u<<c)|(1u<<d);
        bool ok=true;
        for(int k=1;k<=(affine?16:1)&&ok;k++)for(int t=0;t<17;t++){
            unsigned m=0;for(int x:s)m|=1u<<mod(k*x+t);
            if(m<mask){ok=false;break;}
        }
        if(ok)out.push_back(s);
    }return out;
}
struct Solver{
    vector<array<U,17>> f;
    vector<int> q;
    int target;
    uint64_t nodes=0;
    set<U> supports;
    bool stop;
    bool dfs(U S,unsigned rem){
        nodes++;
        if(pc(S)<target)return false;
        int best=-1,bound=65;
        vector<pair<int,U>> g;
        for(unsigned j=0;j<f.size();j++)if(rem>>j&1){
            vector<pair<int,U>> v;
            for(U x:f[j])if(x&S)v.push_back({pc(x&S),x&S});
            if(int(v.size())<=q[j]){rem^=1u<<j;continue;}
            sort(v.begin(),v.end(),greater<>());
            int b=0;for(int i=0;i<q[j];i++)b+=v[i].first;
            if(b<target)return false;
            if(b<bound){best=j;bound=b;g=move(v);}
        }
        if(best<0){supports.insert(S);return true;}
        rem^=1u<<best;
        bool found=false;
        auto choose=[&](auto&&self,int start,int k,U u,int n)->bool{
            if(!k){bool x=dfs(u,rem);found|=x;return x&&stop;}
            if(start+k>int(g.size()))return false;
            int upper=n;for(int i=0;i<k;i++)upper+=g[start+i].first;
            if(upper<target)return false;
            for(int i=start;i+k<=int(g.size());i++){
                int b=n;for(int j=0;j<k;j++)b+=g[i+j].first;
                if(b<target)break;
                if(self(self,i+1,k-1,u|g[i].second,n+g[i].first))return true;
            }return false;
        };
        choose(choose,0,q[best],0,0);
        return found;
    }
};
int main(int argc,char**argv){
    if(argc<4)return 2;
    int target=atoi(argv[1]);bool stop=atoi(argv[2]);
    vector<int> times,qs;
    for(int i=3;i<argc;i+=2){if(i+1==argc)return 2;times.push_back(atoi(argv[i]));qs.push_back(atoi(argv[i+1]));}
    auto A=reps(true),B=reps(false);
    assert(A.size()==11&&B.size()==140);
    uint64_t grids=0,nodes=0,witnesses=0,nsupport=0;
    for(auto a:A)for(auto b:B)for(auto c:B){
        Solver s;s.q=qs;s.target=target;s.stop=stop;s.f.resize(times.size());
        for(auto&v:s.f)v.fill(0);
        int i=0;
        for(int x:a)for(int y:b)for(int z:c){
            for(unsigned k=0;k<times.size();k++){
                int t=times[k];assert(2<=t&&t<=16);
                int p=mod((1-t)*x+t*y+t*(t-1)*z);
                s.f[k][p]|=U(1)<<i;
            }i++;
        }
        assert(i==64);grids++;
        if(s.dfs(~U(0),(1u<<times.size())-1)){
            witnesses++;
            for(U m:s.supports){
                nsupport++;cout<<"S";
                for(auto v:{a,b,c})for(int z:v)cout<<" "<<z;
                cout<<" "<<m<<"\n";
            }
        }
        nodes+=s.nodes;
    }
    assert(grids==215600);
    cerr<<"GRIDS "<<grids<<" WITNESS "<<witnesses<<" SUPPORTS "<<nsupport<<" NODES "<<nodes<<"\n";
}
