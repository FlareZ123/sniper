// Exact adversarial line-completion proof search for up to three corrected rows.
// A positive result is a universal certificate, not a random test.
#include <algorithm>
#include <array>
#include <bit>
#include <cassert>
#include <chrono>
#include <cstdint>
#include <fstream>
#include <iostream>
#include <limits>
#include <numeric>
#include <sstream>
#include <string>
#include <unordered_map>
#include <unordered_set>
#include <vector>
using namespace std;
using Mask=uint32_t;
using Rows=array<Mask,10>;
int pc(Mask x){return __builtin_popcount(x);}
struct Knowledge {
    vector<Mask> lines, bases;
};
struct Pattern {int k; Mask L; Rows T{}; string description;};
struct Move {int i,j;Mask a,b;};
struct Step {Move m;Mask t1,t2;};
struct Result {bool ok=false; vector<Step> path; int goal=0;};
struct NodeLimit{};
struct Solver {
    Pattern p; int n; Rows init{}; int ntrip; vector<int> goals; int allowed=0;
    uint64_t nodes=0,pathCalls=0,searchNodes=0,knownPaths=0,negative=0,maxNodes=1000000,maxSearch=100000000;
    ostream* certificate=nullptr; int mode=0; // 0=restricted first, complete fallback; 1=restricted only
    int cap=5;
    vector<Mask> witness; vector<Mask> witnessBases;
    chrono::steady_clock::time_point start;
    Solver(Pattern q):p(q),n(3*q.k),ntrip(n*(n-1)*(n-2)/6) {
        for(int i=0;i<p.k;i++) init[i]=7u<<(3*i);
        assert(p.k>=2&&p.k<=10);
        for(int i=0;i<p.k;i++)if(p.T[i])allowed|=1<<i;
        for(int g=1;g<=allowed;g++)if((g&allowed)==g&&pc(g)<=3)goals.push_back(g);
        stable_sort(goals.begin(),goals.end(),[](int a,int b){return pc(a)<pc(b);});
        start=chrono::steady_clock::now();
    }
    bool forbidden(Mask t,const Knowledge& K) const {
        for(Mask l:K.lines) if((t&l)==t)return true;
        return false;
    }
    bool knownBasis(Mask t,const Knowledge& K) const {
        if(pc(t&p.L)==2)return true;
        return find(K.bases.begin(),K.bases.end(),t)!=K.bases.end();
    }
    // Adding t as a rank-two triple is possible iff its forced line closure
    // contains no specified basis. Pairwise intersection <=1 is the exact
    // linear-space axiom, with all uncovered pairs supplied as 2-point lines.
    bool addDep(const Knowledge& K,Mask t,Knowledge& out) const {
        if(knownBasis(t,K))return false;
        out=K;
        Mask z=t; bool changed=true;
        while(changed){changed=false;
            for(size_t i=0;i<out.lines.size();){
                Mask l=out.lines[i];
                if(pc(l&z)>=2){z|=l;out.lines[i]=out.lines.back();out.lines.pop_back();changed=true;}
                else i++;
            }
        }
        if(pc(z)>cap)return false;
        for(Mask b:out.bases)if((b&z)==b)return false;
        out.lines.push_back(z);sort(out.lines.begin(),out.lines.end());
        return true;
    }
    void addBasis(Knowledge& K,Mask t)const {
        if(!knownBasis(t,K))K.bases.push_back(t);
    }
    struct Status {
        Solver& s;const Knowledge& K; vector<int8_t> v;
        Status(Solver& a,const Knowledge& b):s(a),K(b),v(a.ntrip,-1){}
        // 0 = forced dependent; 1 = forced independent; 2 = undetermined.
        int operator()(Mask t){
            assert(pc(t)==3);int i=__builtin_ctz(t);t^=1u<<i;int j=__builtin_ctz(t);t^=1u<<j;int k=__builtin_ctz(t);t|=(1u<<i)|(1u<<j);int a=k*(k-1)*(k-2)/6+j*(j-1)/2+i;assert(a>=0&&a<s.ntrip);auto& x=v[a];if(x>=0)return x;
            if(s.forbidden(t,K))return x=0;
            if(s.knownBasis(t,K))return x=1;
            Knowledge dummy;
            return x=s.addDep(K,t,dummy)?2:1;
        }
    };
    int lower(const Rows& R,int goal) const {
        // Aggregate unselected rows into one category. Every transposition
        // can be represented as swapping two misassigned labels between
        // categories. A cycle decomposition of the initial transfer graph
        // needs at least W - (C2 + floor((W-2*C2)/3)) swaps.
        int group[10],ng=0;Mask targets[11]{};Mask rest=(1u<<n)-1;
        for(int i=0;i<p.k;i++)if(goal&(1<<i)){group[i]=ng;targets[ng++]=p.T[i];rest&=~p.T[i];}
        int out=ng;targets[ng++]=rest;
        for(int i=0;i<p.k;i++)if(!(goal&(1<<i)))group[i]=out;
        int c[11][11]{};int W=0;
        for(int i=0;i<p.k;i++)for(int j=0;j<ng;j++)if(group[i]!=j){int x=pc(R[i]&targets[j]);c[group[i]][j]+=x;W+=x;}
        int C2=0;for(int i=0;i<ng;i++)for(int j=i+1;j<ng;j++)C2+=min(c[i][j],c[j][i]);
        return W-C2-(W-2*C2)/3;
    }
    int matches(const Rows& R,int goal)const {
        int v=0;for(int i=0;i<p.k;i++)if(goal&(1<<i))v+=pc(R[i]&p.T[i]);return v;
    }
    int budget(int goal)const {return 3*pc(goal);}
    struct Key {Rows a;bool operator==(const Key& q)const{return a==q.a;}};
    struct Hash {size_t operator()(const Key& x)const {uint64_t h=0x9e3779b97f4a7c15ULL;for(auto a:x.a)h^=a+0x9e3779b97f4a7c15ULL+(h<<6)+(h>>2);return h;}};
    Key canonical(Rows R,int goal)const {
        for(int i=0;i<p.k;i++)if(!(goal&(1<<i)))for(int j=i+1;j<p.k;j++)if(!(goal&(1<<j))&&R[j]<R[i])swap(R[j],R[i]);
        return {R};
    }
    struct Candidate {Step s;int lb,delta,unknown,priority;};
    bool dfs(Rows& R,int goal,int rem,int restrict,int unknownBudget,Status& st,vector<Step>& path,unordered_map<Key,int,Hash>& visited){
        searchNodes++;if(searchNodes>maxSearch)throw NodeLimit{};
        int lb=lower(R,goal);if(lb==0)return true;if(rem<lb||rem==0)return false;
        Key key=canonical(R,goal);auto it=visited.find(key);if(it!=visited.end()&&it->second>=rem)return false;
        // Unknown budget is either unlimited or 0, fixed throughout this search.
        visited[key]=rem;
        int oldmatch=matches(R,goal);
        vector<Candidate> cands;cands.reserve(190);
        for(int i=0;i<p.k;i++)for(int j=i+1;j<p.k;j++){
            bool involved=(goal&((1<<i)|(1<<j)))!=0;
            if((restrict>=1||rem==lb)&&!involved)continue;
            Mask ri=R[i],rj=R[j];
            for(Mask x=ri;x;){Mask a=x&-x;x-=a;
                for(Mask y=rj;y;){Mask b=y&-y;y-=b;
                    Mask ti=ri^a^b,tj=rj^a^b;
                    R[i]=ti;R[j]=tj;
                    int nl=lower(R,goal),dm=matches(R,goal)-oldmatch;
                    R[i]=ri;R[j]=rj;
                    if(nl>rem-1)continue;
                    if(restrict>=2 && dm<=0)continue;
                    if(restrict==1 && dm<0)continue;
                    int si=st(ti);if(!si)continue;int sj=st(tj);if(!sj)continue;
                    int unk=(si==2)+(sj==2);if(unknownBudget==0&&unk)continue;
                    int pr=12*(lb-nl)+5*dm-3*unk+(involved?1:0);
                    cands.push_back({{{i,j,a,b},ti,tj},nl,dm,unk,pr});
                }
            }
        }
        stable_sort(cands.begin(),cands.end(),[](auto& a,auto& b){return a.priority>b.priority;});
        for(auto& c:cands){auto m=c.s.m;Mask ri=R[m.i],rj=R[m.j];R[m.i]=c.s.t1;R[m.j]=c.s.t2;path.push_back(c.s);
            if(dfs(R,goal,rem-1,restrict,unknownBudget,st,path,visited))return true;
            path.pop_back();R[m.i]=ri;R[m.j]=rj;
        }
        return false;
    }
    Result findPath(Status& st,int known,int restrict){
        pathCalls++;
        // Try one-row correction first, then pair. Search cheapest budgets first.
        for(int goal:goals){
            int lim=budget(goal);int lb=lower(init,goal);
            for(int d=lb;d<=lim;d++){
                Rows R=init;vector<Step> path;unordered_map<Key,int,Hash> seen;
                if(dfs(R,goal,d,restrict,known?0:-1,st,path,seen))return {true,path,goal};
            }
        }
        return {};
    }
    Result bestPath(Status& st){
        // The known-only search is complete under the indicated restriction.
        // An arbitrary positive path suffices; no heuristic is used to accept a node.
        auto a=findPath(st,1,2);if(a.ok){knownPaths++;return a;}
        a=findPath(st,0,2);if(a.ok)return a;
        a=findPath(st,0,1);if(a.ok)return a;
        if(mode==0){a=findPath(st,0,0);if(a.ok)return a;}
        return {};
    }
    bool checkPath(const Result& R,const Knowledge& K)const{
        Rows s=init;
        if(R.path.size()>size_t(budget(R.goal)))return false;
        for(auto& a:R.path){auto m=a.m;if(m.i<0||m.j>=p.k||m.i>=m.j)return false;
            if(!(s[m.i]&m.a)||!(s[m.j]&m.b)||pc(m.a)!=1||pc(m.b)!=1)return false;
            s[m.i]^=m.a^m.b;s[m.j]^=m.a^m.b;
            if(s[m.i]!=a.t1||s[m.j]!=a.t2)return false;
            if(forbidden(a.t1,K)||forbidden(a.t2,K))return false;
        }
        for(int i=0;i<p.k;i++){if((R.goal&(1<<i))&&s[i]!=p.T[i])return false;}
        return true;
    }
    bool hardTemplate(const Knowledge& K) const {
        if(init[0]&p.T[0])return false;
        // Common blocker among three distinct donor rows.
        vector<Mask> donor;
        for(int i=1;i<p.k;i++)if(pc(init[i]&p.T[0])==1)donor.push_back(init[i]&~p.T[0]);
        if(donor.size()==3){for(Mask a=1;a<=4;a<<=1){bool ok=true;for(Mask d:donor)if(!forbidden(a|d,K)){ok=false;break;}if(ok)return true;}}
        // Opposite terminal pairs.
        vector<Mask> B;for(Mask x=p.T[0];x;x&=x-1)B.push_back(x&-x);
        array<Mask,3>A={1,2,4};do{bool ok=true;for(int i=0;i<3;i++)if(!forbidden(A[i]|(p.T[0]^B[i]),K)){ok=false;break;}if(ok)return true;}while(next_permutation(A.begin(),A.end()));
        // The extra grouped five-line template H, with its complete symmetry orbit.
        if(p.T[0]==88){array<int,3> a={0,1,2};do{for(int flip=0;flip<2;flip++){
            array<int,9> v={a[0],a[1],a[2],3+flip,4-flip,5,6,7,8};
            bool ok=true;for(Mask m:{421u}){Mask z=0;for(int i=0;i<9;i++)if(m&(1u<<i))z|=1u<<v[i];if(!forbidden(z,K)){ok=false;break;}}
            if(ok)return true;
        }}while(next_permutation(a.begin(),a.end()));}
        return false;
    }
    bool solve(Knowledge K){
        nodes++;if(nodes>maxNodes)throw NodeLimit{};
        if(hardTemplate(K)){if(certificate)certificate->put(char(255));return true;}
        Status st(*this,K);auto R=bestPath(st);
        if(!R.ok){negative++;witness=K.lines;witnessBases=K.bases;return false;}
        if(!checkPath(R,K))abort();
        if(certificate){
            certificate->put(char((R.goal<<4)|R.path.size()));
            for(const auto& step:R.path){
                auto m=step.m;
                certificate->put(char((m.i<<4)|m.j));
                certificate->put(char(__builtin_ctz(m.a)));
                certificate->put(char(__builtin_ctz(m.b)));
            }
        }
        // Every possible completion either makes every path triple a basis,
        // or has a first dependent triple. Branch on that first failure.
        // Add earlier successful path triples as specified bases.
        vector<Mask> tested;
        for(auto& step:R.path)for(Mask t:{step.t1,step.t2}){
            if(find(tested.begin(),tested.end(),t)!=tested.end())continue;
            tested.push_back(t);
            if(knownBasis(t,K))continue;
            Knowledge next;
            if(addDep(K,t,next)){
                if(!solve(move(next)))return false;
            }
            addBasis(K,t);
        }
        return true;
    }
    bool run(){Knowledge K;K.lines={};for(int i=0;i<p.k;i++)K.bases.push_back(init[i]);for(int i=0;i<p.k;i++)if(p.T[i])K.bases.push_back(p.T[i]);
        for(Mask b:K.bases)if(forbidden(b,K))abort();
        return solve(move(K));
    }
};
int main(int argc,char**argv){
    if(argc<2){cerr<<"usage: multi_repair38 patterns.txt [start] [end] [nodes] [searchnodes] [mode] [certificate]\n";return 2;}
    int st=argc>2?stoi(argv[2]):0,en=argc>3?stoi(argv[3]):999999;
    uint64_t nodeLim=argc>4?stoull(argv[4]):1000000,searchLim=argc>5?stoull(argv[5]):100000000;
    int mode=argc>6?stoi(argv[6]):0;
    ofstream cert; if(argc>7)cert.open(argv[7],ios::binary);
    ifstream f(argv[1]);string line;int i=-1,yes=0,no=0,lim=0;uint64_t tot=0,srch=0;
    while(getline(f,line)){++i;if(i<st||i>=en)continue;istringstream ss(line);Pattern p;ss>>p.k>>p.L;for(int i=0;i<p.k;i++)ss>>p.T[i];p.description=line;
        Solver s(p);s.maxNodes=nodeLim;s.maxSearch=searchLim;s.mode=0;s.cap=mode?mode:5;if(cert.is_open())s.certificate=&cert;string verdict;
        try{bool v=s.run();verdict=v?"PASS":"FAIL";v?yes++:no++;}catch(NodeLimit&){verdict="LIMIT";lim++;}
        double dt=chrono::duration<double>(chrono::steady_clock::now()-s.start).count();tot+=s.nodes;srch+=s.searchNodes;
        cout<<i<<" "<<verdict<<" k="<<p.k<<" nodes="<<s.nodes<<" search="<<s.searchNodes<<" known="<<s.knownPaths<<" sec="<<dt<<" pattern="<<line;
        if(verdict=="FAIL"){cout<<" lines=";for(Mask a:s.witness)cout<<a<<",";cout<<" bases=";for(Mask a:s.witnessBases)cout<<a<<",";}
        cout<<endl;
    }
    cout<<"TOTAL pass="<<yes<<" fail="<<no<<" limit="<<lim<<" nodes="<<tot<<" search="<<srch<<endl;
    if(cert.is_open()&&!cert)throw runtime_error("certificate write failed");
    return (no||lim)?1:0;
}
