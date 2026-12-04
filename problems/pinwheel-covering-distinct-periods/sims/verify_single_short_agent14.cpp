#include <algorithm>
#include <cstdint>
#include <iostream>
#include <numeric>
#include <stdexcept>
#include <unordered_map>
#include <vector>
using namespace std;
// Exact finite graph of remaining cooldowns sorted within equal-period teams.
// A directed cycle is equivalent to an infinite valid schedule. No density or theorem pruning.
struct Check {
    vector<int> p, begin, end;
    unordered_map<uint64_t,uint8_t> color;
    uint64_t edges=0;
    Check(vector<int> a): p(move(a)) {
        for(int i=0;i<(int)p.size();) {
            int j=i+1; while(j<(int)p.size() && p[j]==p[i]) ++j;
            begin.push_back(i); end.push_back(j); i=j;
        }
    }
    uint64_t pack(const vector<int>& x) const {
        uint64_t k=0;
        for(int i=(int)x.size()-1;i>=0;--i) k=(k<<4)|x[i];
        return k;
    }
    bool dfs(vector<int> x) {
        uint64_t k=pack(x); auto it=color.find(k);
        if(it!=color.end()) return it->second==1;
        color.emplace(k,1);
        for(size_t j=0;j<begin.size();++j) {
            int i=begin[j]; if(x[i]) continue;
            vector<int> y=x; for(int& v:y) if(v) --v;
            y[i]=p[i]-1; sort(y.begin()+i,y.begin()+end[j]);
            ++edges; if(dfs(move(y))) return true;
        }
        color[k]=2; return false;
    }
    bool run() { return dfs(vector<int>(p.size(),0)); }
};
bool formula(const vector<int>& p) {
    int n=p.size(),a=p[0],t=n-a,q=0;
    for(int i=1;i<n;i++) q+=(p[i]>n);
    if(!q) return true;
    int D=max(2*a,p.back())-n;
    return q<=2*(t/D) && (q+1)*D<=n;
}
void witness(const vector<int>& p) {
    int n=p.size(),a=p[0],q=0;
    vector<int> medium,longs;
    for(int i=1;i<n;i++) (p[i]>n?longs:medium).push_back(i);
    q=longs.size();
    if(!q) return; // simple n-cycle
    int L=max(2*a,p.back()), D=L-n, u=-1, ge=-1;
    for(int i=0;i<=q && u<0;i++) for(int g=a;g<=n;g++) {
        int h=L-g;
        if(h>=a && h<=n && (i+1)*D<=g && (q-i+1)*D<=h) {u=i;ge=g;break;}
    }
    if(u<0) throw runtime_error("no construction");
    vector<int> base(L,-1); base[0]=base[ge]=0;
    for(int j=0;j<u;j++) base[(j+1)*D]=longs[j];
    for(int j=u;j<q;j++) base[ge+(j-u+1)*D]=longs[j];
    int m=medium.size(), k=count(base.begin(),base.end(),-1);
    if(!m && k) throw runtime_error("empty medium");
    int blocks=m?m/gcd(m,k):1, cursor=0;
    vector<int> w;
    for(int b=0;b<blocks;b++) for(int z:base) {
        if(z<0) { z=medium[cursor]; cursor=(cursor+1)%m; }
        w.push_back(z);
    }
    for(int i=0;i<n;i++) {
        vector<int> pos;for(int j=0;j<(int)w.size();j++)if(w[j]==i)pos.push_back(j);
        for(int j=0;j<(int)pos.size();j++) {
            int next=j+1<(int)pos.size()?pos[j+1]:pos[0]+(int)w.size();
            if(next-pos[j]<p[i]) throw runtime_error("bad cyclic gap");
        }
    }
}
int main(int argc,char**argv) {
    int maxn=argc>1?stoi(argv[1]):8;
    if(maxn>10) throw runtime_error("4-bit pack limit: use maxn<=10");
    uint64_t all=0, allpos=0, allstates=0, alledges=0;
    for(int n=3;n<=maxn;n++) {
        uint64_t cases=0,pos=0,states=0,edges=0;
        for(int a=n/2+1;a<n;a++) {
            vector<int> p(n,n);p[0]=a; int cap=n+(n-a)+1;
            auto go=[&](auto&&self,int i,int lo)->void{
                if(i==n) {
                    Check c(p); bool v=c.run(),f=formula(p);
                    if(v!=f) {cerr<<"mismatch:";for(int x:p)cerr<<' '<<x;cerr<<" graph="<<v<<" formula="<<f<<'\n';exit(1);}
                    if(f)witness(p);
                    ++cases;pos+=v;states+=c.color.size();edges+=c.edges;return;
                }
                for(int x=lo;x<=cap;x++){p[i]=x;self(self,i+1,x);}
            };
            go(go,1,n);
        }
        cout<<"n="<<n<<" cases="<<cases<<" positive="<<pos<<" states="<<states<<" edges="<<edges<<endl;
        all+=cases;allpos+=pos;allstates+=states;alledges+=edges;
    }
    cout<<"PASS cases="<<all<<" positive="<<allpos<<" states="<<allstates<<" edges="<<alledges<<endl;
}
