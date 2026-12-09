// Exhaustive parity boundary of a reflection-invariant physical support.
// r is the even number of reflected label pairs in the support.
#include <algorithm>
#include <bit>
#include <cassert>
#include <chrono>
#include <cstdint>
#include <iostream>
#include <numeric>
#include <vector>
using namespace std;
using Mask=uint32_t;

vector<int> fullOrder(const vector<int>& half,int r){
    vector<int>C=half;
    for(int i=r-1;i>=0;i--)C.push_back((half[i]+r)%(2*r));
    return C;
}
vector<int> gapParities(int r,int f){
    vector<int>g(2*r,1);g[2*r-1]=0;
    for(int i=1;i<r-1;i+=2)g[i]=g[2*r-2-i]=(f>>(i/2))&1;
    return g;
}
vector<Mask> good(const vector<int>&C,const vector<int>&g,int r){
    int n=2*r;vector<Mask>out;vector<int>p(n);
    for(int i=1;i<n;i++)p[i]=p[i-1]^g[i-1];
    for(Mask s=1;s<(1u<<n);s++){
        if(!(popcount(s)&1))continue;
        int first=-1,last=-1;bool ok=true;
        for(int i=0;i<n;i++)if(s&(1u<<C[i])){
            if(first<0)first=i;
            else if(p[i]==p[last]){ok=false;break;}
            last=i;
        }
        if(ok&&p[first]==p[last])out.push_back(s);
    }
    return out;
}
// Independent literal verification by summing the input gap parities
// along every forward arc between successive selected labels.
bool literal(const vector<int>&C,const vector<int>&g,Mask s){
    vector<int>idx;int n=C.size();
    for(int i=0;i<n;i++)if(s&(1u<<C[i]))idx.push_back(i);
    if(idx.empty())return false;
    for(size_t j=0;j<idx.size();j++){
        int a=idx[j],b=idx[(j+1)%idx.size()];if(b<=a)b+=n;
        int parity=0;for(int i=a;i<b;i++)parity^=g[i%n];
        if(parity!=1)return false;
    }
    return true;
}
bool solve(const vector<Mask>&r,const vector<Mask>&b,int n,vector<Mask>&w){
    vector<char>is(1u<<n);for(Mask s:b)is[s]=1;
    vector<vector<Mask>>v(n);
    for(Mask s:r)if(is[s])v[countr_zero(s)].push_back(s);
    auto dfs=[&](auto&&self,Mask s,int j)->bool{
        if(j==1){
            if(is[s]&&binary_search(r.begin(),r.end(),s)){w.push_back(s);return true;}
            return false;
        }
        if(popcount(s)<j)return false;
        int a=countr_zero(s);
        for(Mask t:v[a])if((t&s)==t){
            w.push_back(t);if(self(self,s^t,j-1))return true;w.pop_back();
        }
        return false;
    };
    w.clear();return dfs(dfs,(1u<<n)-1,4);
}
int main(int argc,char**argv){
    int r=argc>1?atoi(argv[1]):6;assert(r>=2&&r<=8&&r%2==0);
    int nf=1<<(r/2-1);vector<int>R(r);iota(R.begin(),R.end(),0);
    auto RF=fullOrder(R,r);vector<vector<Mask>>red;
    vector<vector<int>>flags;
    for(int f=0;f<nf;f++){flags.push_back(gapParities(r,f));red.push_back(good(RF,flags.back(),r));}
    vector<int>B=R;uint64_t total=0,bad=0;
    auto start=chrono::steady_clock::now();vector<Mask>w;
    do{
        // Reversing the full blue cycle flips all half signs and leaves
        // the unsigned half-order and all gap flags unchanged.
        for(int sign=0;sign<(1<<(r-1));sign++){
            vector<int>H=B;for(int i=1;i<r;i++)if(sign>>(i-1)&1)H[i]+=r;
            auto BF=fullOrder(H,r);
            for(int f=0;f<nf;f++){
                auto blue=good(BF,flags[f],r);
                for(int h=0;h<nf;h++){
                    total++;
                    if(!solve(red[h],blue,2*r,w)){
                        bad++;if(bad<=20){cerr<<"BAD h="<<h<<" f="<<f<<" B=";for(int x:H)cerr<<x<<",";cerr<<"\n";}
                    }else{
                        assert(w.size()==4);Mask seen=0;
                        for(Mask s:w){assert(s&&!(seen&s));seen|=s;assert(literal(RF,flags[h],s)&&literal(BF,flags[f],s));}
                        assert(seen==(1u<<(2*r))-1);
                    }
                }
            }
        }
    }while(next_permutation(B.begin(),B.end()));
    cout<<"r="<<r<<" total="<<total<<" bad="<<bad<<" seconds="<<chrono::duration<double>(chrono::steady_clock::now()-start).count()<<"\n";
    return bad?1:0;
}
