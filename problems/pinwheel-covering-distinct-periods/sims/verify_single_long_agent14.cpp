#include <algorithm>
#include <cstdint>
#include <iostream>
#include <numeric>
#include <stdexcept>
#include <unordered_map>
#include <vector>
using namespace std;
// Exact cooldown graph, quotienting only permutations within identical periods.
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
        for(int i=(int)x.size()-1;i>=0;--i) k=(k<<8)|x[i];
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
bool formula(int n,int s,int a,int P) {
    int t=n-a,E=n-(s+1)*t;
    if(E<=0||P==n)return true;
    int K=(E+t-1)/t,R=s/K;
    return P<=n+R*t;
}
void verify_word(const vector<int>& p,const vector<int>& w) {
    for(int i=0;i<(int)p.size();i++) {
        vector<int> pos;for(int j=0;j<(int)w.size();j++)if(w[j]==i)pos.push_back(j);
        for(int j=0;j<(int)pos.size();j++) {
            int next=j+1<(int)pos.size()?pos[j+1]:pos[0]+(int)w.size();
            if(next-pos[j]<p[i]) throw runtime_error("bad cyclic gap");
        }
    }
}
void witness(int n,int s,int a,int P,const vector<int>& p) {
    int t=n-a,E=n-(s+1)*t,m=n-s-1;
    if(P==n){vector<int>w(n);iota(w.begin(),w.end(),0);verify_word(p,w);return;}
    if(E<=0) {
        if(s>=a){vector<int>w(s);iota(w.begin(),w.end(),0);verify_word(p,w);return;}
        if(!m)throw runtime_error("missing medium");
        vector<int>w;int c=0,d=0,blocks=m/gcd(m,a-s);
        for(int j=0;j<blocks*a;j++) {
            if((j+1)*s/a!=j*s/a){w.push_back(c);c=(c+1)%s;}
            else {w.push_back(s+d);d=(d+1)%m;}
        }
        verify_word(p,w);return;
    }
    int r=(P-n+t-1)/t, k=s/r, G=n+r*t, rem=E;
    vector<int> gaps(s+r+1,t);
    for(int i=0;i<k&&rem;i++) {
        int add=min(t,rem); gaps[r+i*r]+=add; rem-=add;
    }
    if(rem||accumulate(gaps.begin(),gaps.end(),0)!=G)throw runtime_error("bad spike allocation");
    vector<int> base(G,-1);base[0]=n-1;int pos=0;
    for(int i=0;i<s+r;i++){pos+=gaps[i];base[pos]=-2;}
    int medium=G-s-r-1;
    if(!m&&medium)throw runtime_error("missing medium");
    int shortblocks=s/gcd(s,s+r),medblocks=m?m/gcd(m,medium):1;
    int blocks=lcm(shortblocks,medblocks),c=0,d=0;
    vector<int>w;
    for(int j=0;j<blocks;j++)for(int x:base){
        if(x==-2){x=c;c=(c+1)%s;}
        else if(x==-1){x=s+d;d=(d+1)%m;}
        w.push_back(x);
    }
    verify_word(p,w);
}
int main(int argc,char**argv){
    int maxn=argc>1?stoi(argv[1]):8;if(maxn>8)throw runtime_error("8-bit pack limit: n<=8");
    uint64_t all=0,allpos=0,allstates=0,alledges=0;
    for(int n=2;n<=maxn;n++){
        uint64_t cases=0,pos=0,states=0,edges=0;
        for(int s=1;s<n;s++)for(int a=1;a<n;a++)for(int P=n;P<=n+s*(n-a)+1;P++){
            vector<int> p(n,n);fill(p.begin(),p.begin()+s,a);p.back()=P;
            Check c(p);bool v=c.run(),f=formula(n,s,a,P);
            if(v!=f){cerr<<"mismatch n="<<n<<" s="<<s<<" a="<<a<<" P="<<P<<" graph="<<v<<" formula="<<f<<'\n';return 1;}
            if(f)witness(n,s,a,P,p);
            cases++;pos+=v;states+=c.color.size();edges+=c.edges;
        }
        cout<<"n="<<n<<" cases="<<cases<<" positive="<<pos<<" states="<<states<<" edges="<<edges<<endl;
        all+=cases;allpos+=pos;allstates+=states;alledges+=edges;
    }
    cout<<"PASS cases="<<all<<" positive="<<allpos<<" states="<<allstates<<" edges="<<alledges<<endl;
}
