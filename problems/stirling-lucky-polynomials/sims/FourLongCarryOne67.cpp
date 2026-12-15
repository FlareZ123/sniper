// Exact abstract ordered-chain/marked-exterior certificate for carry-one J=4.
// Generated cap vectors are integer ceilings in units of 1/prod(k_i!).
// No entry state, numerical displacement, or chronological history is sampled.
#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <fstream>
#include <iostream>
#include <map>
#include <numeric>
#include <set>
#include <sstream>
#include <stdexcept>
#include <string>
#include <vector>
using namespace std;
using I=__int128_t;
using A=array<int,4>;
using Poly=array<I,16>;
I F[27];
I parse(const string &s){I x=0;assert(!s.empty());for(char c:s){assert(c>='0'&&c<='9');x=10*x+(c-'0');}return x;}
string show(I x){if(!x)return "0";string s;while(x){s.push_back('0'+int(x%10));x/=10;}reverse(s.begin(),s.end());return s;}
struct Target{int h,m;bool fail=false;array<vector<Poly>,16> caps;};
struct Solver{
    vector<int> ks;int C,B,q;A tp;
    vector<vector<A>> opts;vector<A> chosen;vector<I> marg;
    vector<Target> targets;
    I den=1,patcount=0,extcount=0,comparecount=0;
    int idx(A a)const{return ((a[0]*B+a[1])*B+a[2])*B+a[3];}
    // Any actual partial map of decreasing length types to chain tails is
    // weakly monotone; extend to a total weakly monotone map (extra candidates).
    void genopt(int k,int i,int lo,A a,vector<A>&o){
        if(i==q){o.push_back(a);return;}
        for(int p=lo;p<k-1;p++){a[i]=p;genopt(k,i+1,p,a,o);}
    }
    void one(){
        ++patcount;fill(marg.begin(),marg.end(),0);
        vector<Poly> w(C);
        for(int c=0;c<C;c++)for(int s=0;s<16;s++){
            vector<int> pos;
            for(int i=0;i<4;i++)if(s>>i&1)pos.push_back(chosen[c][tp[i]]);
            sort(pos.begin(),pos.end());
            if(adjacent_find(pos.begin(),pos.end())!=pos.end()){w[c][s]=0;continue;}
            I d=1;int prev=-1;
            for(int p:pos){d*=F[p-prev-1];prev=p;}
            d*=F[ks[c]-prev-1];assert(F[ks[c]]%d==0);
            w[c][s]=F[ks[c]]/d;
        }
        // Four time identities assigned to chains; collision within a chain
        // is excluded. Store every marginal (0 = wildcard) once.
        for(int a=1;a<=C;a++)for(int b=1;b<=C;b++)
        for(int c=1;c<=C;c++)for(int d=1;d<=C;d++){
            A v{a,b,c,d};int masks[16]={};
            for(int i=0;i<4;i++)masks[v[i]-1]|=1<<i;
            I n=1;for(int j=0;j<C;j++)n*=w[j][masks[j]];
            if(!n)continue;
            for(int s=0;s<16;s++){
                A fix{};for(int i=0;i<4;i++)if(s>>i&1)fix[i]=v[i];
                marg[idx(fix)]+=n;
            }
        }
        // Each type has at most one exterior candidate. Its chain is fixed;
        // zero means none. All other candidates in the relaxation are internal.
        for(int a=0;a<=C;a++)for(int b=0;b<=C;b++)
        for(int c=0;c<=C;c++)for(int d=0;d<=(q==4?C:0);d++){
            A v{a,b,c,d},e;int Amsk=0;
            for(int i=0;i<4;i++){e[i]=v[tp[i]];if(e[i])Amsk|=1<<i;}
            bool relevant=false;
            for(auto &t:targets)if(!t.caps[Amsk].empty())relevant=true;
            if(!relevant)continue;
            bool valid=true;unsigned forbidden[4]={};
            // Exterior first segment ends at the row's terminal endpoint:
            // every other eligible length at that same tail must be smaller.
            // Two different exterior lengths at one tail are impossible.
            for(int t=0;t<q;t++)if(v[t]){
                int c=v[t]-1,p=chosen[c][t];
                for(int u=0;u<t;u++)if(chosen[c][u]==p){
                    if(v[u]==v[t]){valid=false;break;}
                    forbidden[u]|=1u<<c;
                }
                if(!valid)break;
            }
            if(!valid)continue;
            ++extcount;
            I z[16]={};
            for(int s=Amsk;;s=(s-1)&Amsk){
                // Inclusion-exclusion over excluded chains in each coordinate.
                // An identity is exterior iff assigned to its fixed ext chain.
                int lists[4][20],lens[4];bool signs[4][20];
                for(int i=0;i<4;i++){
                    int t=tp[i];lens[i]=0;
                    if(s>>i&1){lists[i][0]=e[i];signs[i][0]=false;lens[i]=1;}
                    else{
                        lists[i][0]=0;signs[i][0]=false;lens[i]=1;
                        unsigned bad=forbidden[t];if(e[i])bad|=1u<<(e[i]-1);
                        for(int c=0;c<C;c++)if(bad>>c&1){
                            lists[i][lens[i]]=c+1;signs[i][lens[i]++]=true;
                        }
                    }
                }
                I sum=0;
                for(int a=0;a<lens[0];a++)for(int b=0;b<lens[1];b++)
                for(int c=0;c<lens[2];c++)for(int d=0;d<lens[3];d++){
                    I x=marg[idx(A{lists[0][a],lists[1][b],lists[2][c],lists[3][d]})];
                    if(signs[0][a]^signs[1][b]^signs[2][c]^signs[3][d])sum-=x;
                    else sum+=x;
                }
                assert(sum>=0);z[s]=sum;if(!s)break;
            }
            I total=accumulate(z,z+16,I(0));
            for(auto &t:targets)if(total>t.h*den){
                for(auto &cap:t.caps[Amsk]){
                    I x=0;
                    for(int s=0;s<16;s++){
                        if(q==3){
                            // Repeat type is identities 0 and 1. Group the two
                            // exterior identity choices, using ONE even cap.
                            if((s&3)==2||(s&3)==3)continue;
                            I odd=z[s]+((s&3)==1?z[s^3]:0);
                            x+=min(odd,cap[s]);
                        }else x+=min(z[s],cap[s]);
                    }
                    ++comparecount;
                    if(x>t.h*den){
                        cerr<<"FAIL h="<<t.h<<" m="<<t.m<<" H="<<(q==3?2:1)
                            <<" scaled="<<show(x)<<" target="<<show(t.h*den)<<" shape=";
                        for(int k:ks)cerr<<k<<",";cerr<<"\n";
                        throw runtime_error("unpaid abstract candidate pattern");
                    }
                }
            }
        }
    }
    void go(int i){if(i==C){one();return;}for(A a:opts[i]){chosen[i]=a;go(i+1);}}
    void run(int H,vector<int> k){
        ks=k;C=ks.size();B=C+1;q=H==1?4:3;
        assert(C>0&&C<=13&&accumulate(ks.begin(),ks.end(),0)<=26);
        den=1;for(int x:ks){assert(x>=2&&x<=26);den*=F[x];}
        // With sum k<=26, C<=13, m<=8, all scaled counts fit signed 128-bit.
        opts.resize(C);chosen.resize(C);marg.resize(B*B*B*B);
        for(int i=0;i<C;i++)genopt(ks[i],0,0,A{},opts[i]);
        if(H==1){tp={0,1,2,3};go(0);}
        else{
            // Repeat identities 0 and 1 have a globally consistent rank
            // among the three decreasing numerical marked lengths.
            for(int rep=0;rep<3;rep++){
                tp[0]=tp[1]=rep;int t=2;
                for(int j=0;j<3;j++)if(j!=rep)tp[t++]=j;
                go(0);
            }
        }
    }
};
int main(int argc,char**argv){
    assert(argc==5);F[0]=1;for(int i=1;i<=26;i++)F[i]=F[i-1]*i;
    int H=atoi(argv[1]);assert(H==1||H==2);
    ifstream in(argv[2]);assert(in);
    map<vector<int>,map<pair<int,int>,Target>> shapes;
    string l;long long vecs=0;
    while(getline(in,l)){
        istringstream ss(l);int h,m,a;string s;assert(bool(ss>>s>>h>>m>>a));
        replace(s.begin(),s.end(),',',' ');istringstream p(s);vector<int> k;int v;
        while(p>>v)k.push_back(v);
        assert(h>=12&&h<=23&&m>=2&&m<=8&&a>=0&&a<16);
        assert(accumulate(k.begin(),k.end(),0)<=h+3&&is_sorted(k.begin(),k.end()));
        auto &t=shapes[k][{h,m}];t.h=h;t.m=m;Poly cap;
        for(I &x:cap){string n;assert(bool(ss>>n));x=parse(n);}
        string extra;assert(!(ss>>extra));t.caps[a].push_back(cap);++vecs;
    }
    long long targets=0;I patterns=0,ext=0,comparisons=0;
    for(auto &[k,ts]:shapes){
        Solver s;for(auto &[hm,t]:ts)s.targets.push_back(t);
        s.run(H,k);targets+=s.targets.size();patterns+=s.patcount;
        ext+=s.extcount;comparisons+=s.comparecount;
    }
    assert(targets==atoll(argv[3])&&vecs==atoll(argv[4])&&targets>0);
    cout<<"PASS H="<<H<<" targets="<<targets<<" shapes="<<shapes.size()
        <<" cap_vectors="<<vecs<<" local_patterns="<<show(patterns)
        <<" exterior_patterns="<<show(ext)<<" joint_comparisons="<<show(comparisons)<<"\n";
}
