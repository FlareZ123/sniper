// Exact finite graph-minor certificate for the cubic abelian Haar spectra.
// C++17, no planarity library. A case passes only via an explicit K3,3/K5 minor
// or a listed allowed local word / explicitly planar maximal matching.
#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <cstdlib>
#include <iostream>
#include <set>
#include <string>
#include <vector>
using namespace std;
using Mask=uint32_t;
struct Graph {
    vector<Mask> a;
    explicit Graph(int n):a(n){}
    void add(int u,int v){if(u==v)return;a[u]|=Mask(1)<<v;a[v]|=Mask(1)<<u;}
    void contract(int u,int v){ // actual edge; merge v into u
        assert(a[u]>>v&1);
        Mask z=(a[u]|a[v])&~((Mask(1)<<u)|(Mask(1)<<v));a[u]=z;a[v]=0;
        for(int j=0;j<(int)a.size();++j)if(j!=u&&j!=v){
            a[j]&=~(Mask(1)<<v);if(z>>j&1)a[j]|=Mask(1)<<u;else a[j]&=~(Mask(1)<<u);
        }
    }
    int order()const{int n=0;for(auto x:a)n+=x!=0;return n;}
    bool k33()const{
        int n=a.size();
        for(int i=0;i<n;++i)if(__builtin_popcount(a[i])>=3)
            for(int j=i+1;j<n;++j)if(__builtin_popcount(a[i]&a[j])>=3)
                for(int k=j+1;k<n;++k)if(__builtin_popcount(a[i]&a[j]&a[k])>=3)return true;
        return false;
    }
    bool k5()const{int n=0;for(auto x:a)if(x){++n;if(__builtin_popcount(x)!=4)return false;}return n==5;}
    void simplify(){for(int i=0;i<(int)a.size();++i)if(a[i]&&__builtin_popcount(a[i])<=2){contract(__builtin_ctz(a[i]),i);i=-1;}}
};
// Seeds are only a compact deterministic way to choose edge contractions.
// There is no probabilistic inference: every rejected case has a checked minor.
bool minorTrial(Graph g,Mask seed){
    g.simplify();
    while(g.order()>=5){
        if(g.k33()||g.k5())return true;
        vector<pair<int,int>> es;
        for(int u=0;u<(int)g.a.size();++u)for(int v=u+1;v<(int)g.a.size();++v)if(g.a[u]>>v&1)es.emplace_back(u,v);
        if(es.empty())return false;
        seed=seed*1664525u+1013904223u;
        auto [u,v]=es[seed%es.size()];g.contract(u,v);g.simplify();
    }
    return false;
}
const set<string> localPatterns={"A.BCC","ABBC.","ABBCA","ABBCB","ACBCB","ACBCC","B.C.C","B.CAC","BBC..","BBCA.","BBCAB","BCC.C","BCCAB","BCCAC","CBBC.","CBBCA","CBBCB","CCBCB","CCBCC"};
const set<string> mixed8={"AAAAAAAA","ABBCABBC","CCCCCCCC"}; // rotation representatives
const string phase12="ABCABCABCABC";
struct Case {
    string name;int n;bool window=false,product=false;int shiftC=-2;
    int low()const{return window?-1:0;}
    int high()const{return window?n+1:n-1;}
    bool inside(int i)const{return 0<=i&&i<n;}
    int mod(int i)const{i%=n;return i<0?i+n:i;}
    // Row and target labels before exterior identification.
    int target(int i,int d)const{
        if(window)return i+(d==0?0:d==1?1:-2);
        if(!product)return mod(i+(d==0?0:d==1?1:shiftC));
        int x=i%6,y=i/6;
        if(d==0)return i;if(d==1)return (x+1)%6+6*y;return (x+2)%6+6*(1-y);
    }
    bool incidence(int i,int d)const{return !window||inside(i)||inside(target(i,d));}
    bool allowed(int i,int d)const{return incidence(i,d)&&!(window&&i==4&&d==0);}
    int bit(int j)const{return window?j+2:j;}
    int E(int i)const{return inside(i)?i:2*n;}
    int O(int j)const{return inside(j)?n+j:2*n;}
    int translate(int i,int t)const{
        if(!product)return mod(i+t);
        return (i%6+t%6)%6+6*((i/6+t/6)%2);
    }
    bool canonical(const string&w)const{
        if(window)return true;
        for(int t=1;t<n;++t){string v(n,'.');for(int i=0;i<n;++i)v[translate(i,t)]=w[i];if(v<w)return false;}return true;
    }
    bool permitted(const string&w)const{
        if(window)return localPatterns.count(w.substr(3,5));
        if(name=="mixed8")return mixed8.count(w);
        if(name=="pure12"||name=="double12")return w==phase12;
        return false;
    }
    Graph quotient(const string&w)const{
        vector<int> lab(2*n+1);for(int i=0;i<=2*n;++i)lab[i]=i;
        for(int i=low();i<=high();++i)if(w[i-low()]!='.'){
            int d=w[i-low()]-'A',e=E(i),o=O(target(i,d));
            assert(allowed(i,d)||!window);
            if(o==2*n)lab[e]=2*n;else lab[o]=e;
        }
        Graph g(2*n+1);
        for(int i=low();i<=high();++i)for(int d=0;d<3;++d)if(incidence(i,d))g.add(lab[E(i)],lab[O(target(i,d))]);
        return g;
    }
};
struct Solver {
    const Case& c;string w;long long maxima=0,orbits=0,allowed=0,neg=0,trials=0,deleted=0;int maxTrial=0;
    explicit Solver(const Case& c):c(c),w(c.high()-c.low()+1,'.'){}
    void reject(const string& s){
        Graph g=c.quotient(s);int z=0;while(z<100000&&!minorTrial(g,Mask(z)))++z;
        if(z==100000){cerr<<"MISSING CERTIFICATE "<<c.name<<" "<<s<<"\n";exit(1);}
        ++neg;trials+=z+1;maxTrial=max(maxTrial,z+1);
    }
    void leaf(Mask used){
        for(int i=c.low();i<=c.high();++i)if(w[i-c.low()]=='.')for(int d=0;d<3;++d)
            if(c.allowed(i,d)&&!(used>>c.bit(c.target(i,d))&1))return;
        ++maxima;if(!c.canonical(w))return;++orbits;
        if(c.permitted(w)){++allowed;return;}reject(w);
    }
    void enumerate(int i,Mask used){
        if(i>c.high()){leaf(used);return;}
        w[i-c.low()]='.';enumerate(i+1,used);
        for(int d=0;d<3;++d)if(c.allowed(i,d)){
            int b=c.bit(c.target(i,d));if(used>>b&1)continue;
            w[i-c.low()]='A'+d;enumerate(i+1,used|(Mask(1)<<b));
        }
        w[i-c.low()]='.';
    }
    void deletionChecks(const string& s,bool onlyAC){
        for(int i=0;i<c.n;++i){if(onlyAC&&s[i]=='B')continue;string t=s;t[i]='.';reject(t);++deleted;}
    }
    void run(){
        enumerate(c.low(),0);
        if(c.name=="mixed8")for(auto&s:mixed8)deletionChecks(s,false);
        if(c.name=="pure12")deletionChecks(phase12,true);
        if(c.name=="double12")deletionChecks(phase12,false);
        cout<<c.name<<": maxima="<<maxima<<" orbits="<<orbits<<" allowed="<<allowed<<" deleted="<<deleted<<" negative_certificates="<<neg<<" trials="<<trials<<" max_trial="<<maxTrial<<"\n";
    }
};
int main(){
    vector<Case> cs={{"window8",8,true,false,-2},{"mixed7",7,false,false,-2},{"mixed8",8,false,false,-2},{"mixed9",9,false,false,-2},{"pure12",12,false,false,8},{"double12",12,false,true,0}};
    for(auto&c:cs){Solver s(c);s.run();}
}
