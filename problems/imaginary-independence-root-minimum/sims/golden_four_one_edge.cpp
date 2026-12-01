// Exact one-edge five-deletion extension. No sampling.
// g++ -O3 -std=c++17 golden_four_one_edge.cpp -o check && ./check
#include <bits/stdc++.h>
using namespace std;
using U=uint32_t;using R=array<int64_t,4>;using I=int64_t;
const U A[]={38322174,30441469,85131259,36683767,53264367,44941279,16809919,44351359,48840447,37584383,7126015,111917055,117878783,36478975,115573318,50166973,85117736,32856076,116045496,120893241,82543110,119467960,118932739,85379490,116068438,23919545,33380356};
R operator+(R a,R b){for(int i=0;i<4;i++)a[i]+=b[i];return a;}
R operator-(R a,R b){for(int i=0;i<4;i++)a[i]-=b[i];return a;}
R mulx(R a){return {-a[3],a[0],a[1]-3*a[3],a[2]};}
R target(R a){return {-a[1],3*a[0]-a[2],-a[3],a[0]};}
I dot(R a,R b){I t=0;for(int i=0;i<4;i++)t+=a[i]*b[i];return t;}
struct Hash {size_t operator()(const R&a) const {uint64_t h=0x9e3779b97f4a7c15ULL;for(auto x:a){h^=uint64_t(x)+0x9e3779b97f4a7c15ULL+(h<<6)+(h>>2);}return h;}};
const R dirs[]={
{507,9195,0,-3898},{-6024,7831,0,1543},{-2058,8271,1654,-4962},
{-4151,8159,1800,-3600},{-4308,8287,1637,-3174},{-2226,8864,1094,-3908},
{-4142,8127,1833,-3666},{-8662,3176,3578,-1444},{-10000,0,0,0},
{-5020,7674,2111,-3383},{-5779,7901,1445,-1445},{-9021,528,4009,-1504},
{-5162,7544,2186,-3415},{-7243,6402,2195,-1317},{-4174,8105,1838,-3676},
{-5077,7628,2128,-3392},{-2154,8920,1014,-3842},{-6532,7493,1089,64},
{-8832,-407,4279,-1879},{-1029,9150,572,-3858},{-7455,5942,2511,-1674},
{-8336,-3972,3838,0},{497,9199,0,-3891},{-1620,9166,660,-3595},
{-8580,3431,3545,-1430},{-10000,0,0,0},{378,9238,0,-3810},
{-4322,8282,1631,-3173},{-1008,9104,617,-3965},{-6694,6255,2834,-2834},
{-9972,-745,0,0},
{1,0,0,0},{-1,0,0,0},{0,1,0,0},{0,-1,0,0},{0,0,1,0},{0,0,-1,0},{0,0,0,1},{0,0,0,-1}};
vector<U> rems;
void gen(U s,U rem,int k,int e){
    if(e>1)return;
    if(k==0){if(e==1)rems.push_back(rem);return;}
    while(s){int u=__builtin_ctz(s);s&=s-1;gen(s,rem|(1u<<u),k-1,e+__builtin_popcount(A[u]&rem));}
}
int main(){
    gen((1u<<27)-1,0,5,0);assert(rems.size()==112);
    vector<R> f(1u<<22);int cut=0,pairs=0,residual=0;
    for(int ix=0;ix<(int)rems.size();ix++){
        U rem=rems[ix];vector<int>b;for(int j=0;j<27;j++)if(!(rem>>j&1))b.push_back(j);
        U adj[22];for(int j=0;j<22;j++){adj[j]=0;for(int k=0;k<22;k++)if(A[b[j]]>>b[k]&1)adj[j]|=1u<<k;}
        f[0]={1,0,0,0};
        for(U s=1;s<f.size();s++){int u=__builtin_ctz(s);U t=s&(s-1);f[s]=f[t]+mulx(f[t&adj[u]]);}
        R T=target(f.back());
        unordered_set<R,Hash> uniq;uniq.reserve(250000);for(const R&r:f)uniq.insert(r);
        vector<R> p(uniq.begin(),uniq.end());size_t old=p.size();
        for(int it=0;it<10&&!p.empty();it++){
            size_t before=p.size();
            for(R w:dirs){if(p.empty())break;I M=LLONG_MIN;for(R r:p)M=max(M,dot(r,w));I z=dot(T,w)-3*M;
                p.erase(remove_if(p.begin(),p.end(),[&](R r){return dot(r,w)<z;}),p.end());}
            if(p.size()==before)break;
        }
        cout<<ix<<" "<<old<<" -> "<<p.size();
        if(p.empty()){++cut;cout<<" cut\n";continue;}
        if(p.size()>5000){++residual;cout<<" unresolved\n";continue;}
        vector<I> low,high;
        for(R w:dirs){I lo=LLONG_MAX,hi=LLONG_MIN;for(R r:p){I z=dot(r,w);lo=min(lo,z);hi=max(hi,z);}
            I z=dot(T,w);low.push_back(max(2*lo,z-2*hi));high.push_back(min(2*hi,z-2*lo));}
        vector<int> order(low.size());iota(order.begin(),order.end(),0);
        sort(order.begin(),order.end(),[&](int a,int b){return high[a]-low[a]<high[b]-low[b];});
        unordered_set<R,Hash> table;
        for(size_t i=0;i<p.size();i++)for(size_t j=i;j<p.size();j++){
            R r=p[i]+p[j];bool ok=true;
            for(int k:order){I z=dot(r,dirs[k]);if(z<low[k]||z>high[k]){ok=false;break;}}
            if(!ok)continue;
            if(table.count(T-r)||r+r==T){cerr<<"Unexpected four-sum at base "<<ix<<"\n";return 1;}
            table.insert(r);
        }
        ++pairs;cout<<" pairtable "<<table.size()<<" exact\n";
    }
    cout<<"cut "<<cut<<" pair "<<pairs<<" unresolved "<<residual<<"\n";
    assert(cut==71&&pairs==4&&residual==37);
}
