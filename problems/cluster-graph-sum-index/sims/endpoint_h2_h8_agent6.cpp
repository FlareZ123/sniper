#include <bits/stdc++.h>
using namespace std;
// Exact small-range prefix sum masks. Tested h=2,...,8.
constexpr int OFF=256, SZ=1024; using B=bitset<SZ>;
struct Hash { size_t operator()(B const& b)const{return hash<B>()(b);} };
using BS=unordered_set<B,Hash>;
B rest(const vector<int>& A,int C,int shift=0){B out;for(size_t i=0;i<A.size();i++)for(size_t j=i+1;j<A.size();j++){int s=A[i]+A[j]+shift;if(s<=C){assert(s+OFF>=0&&s+OFF<SZ);out.set(s+OFF);}}return out;}
int lmax(int e,int h){return e==h?h-1:e==h+1?h+1:h;}
// enumerate all k-subsets of [lo,hi]
template<class Fun>void choose(int lo,int hi,int k,vector<int>& v,Fun&& fn){if(k==0){fn(v);return;}for(int x=lo;x<=hi-k+1;x++){v.push_back(x);choose(x+1,hi,k-1,v,fn);v.pop_back();}}
vector<vector<int>> smalls(int lo,int n,int h){vector<vector<int>> out;vector<int> tmp;choose(lo,lo+n+h-1,h,tmp,[&](const vector<int>& holes){vector<int>A;for(int x=lo;x<lo+n+h;x++)if(!binary_search(holes.begin(),holes.end(),x))A.push_back(x);out.push_back(move(A));});return out;}
BS profiles(int ch,int lm,const vector<int>& small,int C,int shift,int budget,const B& base){BS out;for(int l=0;l<=lm;l++){int mn=ch-l;if(binary_search(small.begin(),small.end(),mn))continue;vector<int> mand;for(int x:small)if(x>mn)mand.push_back(x);if((int)mand.size()>l)continue;int hi=C-shift-mn;vector<int> free;for(int x=mn+1;x<=hi;x++)if(!binary_search(mand.begin(),mand.end(),x))free.push_back(x);int left=l-mand.size();vector<int> tmp;for(int k=0;k<=left && k<=(int)free.size();k++){choose(0,(int)free.size()-1,k,tmp,[&](const vector<int>& ix){vector<int>A;for(int x=mn;x<=hi;x++)if(!binary_search(mand.begin(),mand.end(),x)){bool excluded=false;for(int i:ix)if(free[i]==x){excluded=true;break;}if(!excluded)A.push_back(x);}B p=rest(A,C,shift);if((p|base).count()<=(size_t)budget)out.insert(p);});}}return out;}
bool possible(int ch,int lm,int n,int lo,int hi,int C,int shift,int budget){
    int c=C-shift;
    int all=max(0,2*n-3-max(0,2*hi-1-c));
    if(all>budget)return false;
    for(int l=0;l<=lm;l++){
        int mn=ch-l;
        int below=max(0,min(hi,mn-1)-lo+1),above=max(0,hi-max(lo,mn+1)+1);
        for(int q=max(0,n-below);q<=min({l,n,above});q++){
            int k=n-q,top=min(hi,mn-1);
            int low=max(0,2*k-3-max(0,2*top-1-c));
            int big=max(0,c-2*mn-l);
            if(low+big<=budget)return true;
        }
    }
    return false;
}
int main(int argc,char**argv){int H=argc>1?atoi(argv[1]):2;if(H<2||H>8){cerr<<"supported h=2,...,8\n";return 2;}long long counts[7]={};int emax=7*H+10;for(int e=max(H,2);e<=emax;e++){for(int g=max(max(H,2),e-1);g<=min(emax,e+1);g++){if(max(e,g)>2*min(e,g)-H)continue;int lF=lmax(g,H),lO=lmax(e,H);for(int m=0;m<2;m++){int lo=m?((H+1)/2+1-g):((H+1)/2-e),hi=m?0:-1;for(int v=lo;v<=hi;v++){int a=m?0:v,b=m?v:0,f=b+g,o=a+e,T=min(2*f+1,2*o+2);if(T<m+H+2)continue;for(int h0=m+1;h0<=f+o+H+1;h0++){int C=min(h0+H,T-1),budget=C-H-m-1;if(budget<0)continue;counts[0]++;if(!possible(f,lF,e,h0-a-e,h0-a+H-1,C,0,budget)||!possible(o,lO,g,h0-b-g,h0-b+H-1,C,1,budget))continue;auto Es=smalls(h0-a-e,e,H);vector<vector<int>> Gs;for(auto&E:Es){B ep=rest(E,C);if(ep.count()>(size_t)budget)continue;auto fp=profiles(f,lF,E,C,0,budget,ep);if(fp.empty())continue;counts[1]++;if(Gs.empty())Gs=smalls(h0-b-g,g,H);for(auto&G:Gs){B base=ep|rest(G,C,1);if(base.count()>(size_t)budget)continue;counts[2]++;auto op=profiles(o,lO,G,C,1,budget,base);if(op.empty())continue;counts[3]++;for(auto&p:fp){B pp=p|base;if(pp.count()>(size_t)budget)continue;counts[4]++;for(auto&q:op){counts[5]++;if((pp|q).count()<=(size_t)budget){counts[6]++;cout<<"SURV h="<<H<<" e,g,a,b,m,h0,C,budget="<<e<<","<<g<<","<<a<<","<<b<<","<<m<<","<<h0<<","<<C<<","<<budget<<" E:";for(int x:E)cout<<x<<",";cout<<" G:";for(int x:G)cout<<x<<",";cout<<"\n";return 1;}}}}}}}}}cerr<<"done e="<<e<<" count="<<counts[0]<<"\n";}cout<<"PASS h="<<H<<" counts";for(auto x:counts)cout<<" "<<x;cout<<"\n";
const long long expected[7]={44478,93480,175024,285946,446560,644422,910710};if(counts[0]!=expected[H-2]||counts[1]!=(H==2?2:0)||counts[2]!=(H==2?1:0)||counts[3]||counts[4]||counts[5]||counts[6])return 3;
}
