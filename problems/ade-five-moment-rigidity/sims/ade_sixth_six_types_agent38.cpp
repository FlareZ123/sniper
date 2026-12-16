#include <array>
#include <vector>
#include <algorithm>
#include <iostream>
#include <cstdint>
#include <cassert>
#include <string>
using namespace std;
using I=int64_t;using W=__int128_t;using V=array<I,7>;using VW=array<W,7>;
struct R{V b;int rank;};struct Term{int type,k,z,p,n;};struct Pair{int a,b,p,n;};
I C[150][8],D[150][150]; V A[150]; vector<R> cache[150];vector<R>* small;
I nodes,skipped,window,tests,hits; int p,n,N,L;V target;
I patterns,range_reject,full_search,tot_small,tot_large,tot_visited,tot_skipped,tot_windows,tot_tests,tot_hits;
vector<int> ranks,residue;vector<VW> cols;vector<Term> terms;vector<vector<Pair>> by;
W readW(){string s;cin>>s;W x=0;bool neg=s[0]=='-';for(size_t i=neg;i<s.size();i++){assert(s[i]>='0'&&s[i]<='9');x=10*x+s[i]-'0';}return neg?-x:x;}
I upper(int rem,int m,int j){return (rem/m)*C[m][j]+C[rem%m][j];}
void genSmall(int r,int minr,V v){small->push_back({v,r});for(int k=minr;r+k<=p;k++){V w=v;for(int j=0;j<7;j++)w[j]+=A[k][j];genSmall(r+k,k,w);}}
void genLarge(int r,int m,V v){
    int rem=n-r;
    I lo=target[6]+v[6]-p/7,hi=target[6]+v[6]+upper(rem,m,7);
    auto it=lower_bound(small->begin(),small->end(),lo,[](const R& a,I x){return a.b[6]<x;});
    if(it==small->end()||it->b[6]>hi){skipped+=D[m][rem];return;}
    for(int j=1;j<=6;j++)if(target[j]+v[j]>C[p][j+1]||target[j]+v[j]+upper(rem,m,j+1)<0){skipped+=D[m][rem];return;}
    nodes++;
    I center=target[6]+v[6];hi=center+rem/7;
    for(;it!=small->end()&&it->b[6]<=hi;it++){
        window++;int pp=p-it->rank,nn=rem;
        I z7=center-it->b[6];if(z7>pp/7||z7<-(nn/7))continue;
        tests++;bool ok=true;V d{};
        for(int j=6;j>=0;j--){I z=target[j]-it->b[j]+v[j];int k=j+1;
            for(int i=j+1;i<7;i++){z-=C[i+1][k]*d[i];} d[j]=z;
            if(z>pp/k||z<-(nn/k)){ok=false;break;}
            if(z>=0)pp-=int(z)*k;else nn+=int(z)*k;
        }
        if(ok){hits++;cerr<<"completion at residual ranks "<<it->rank<<" "<<r<<"\n";for(int j=0;j<7;j++)cerr<<d[j]<<' ';cerr<<'\n';}
    }
    for(int k=min(m,rem);k>=8;k--){V w=v;for(int j=0;j<7;j++)w[j]+=A[k][j];genLarge(r+k,k,w);}
}
void solve(const int* ids,int k,int rp,int rn){
    patterns++;p=N-rp;n=N-rn;int sign=1;if(p>n){swap(p,n);sign=-1;}
    for(int j=0;j<7;j++){W z=0;for(int a=0;a<k;a++){auto t=terms[ids[a]];z-=W(sign)*t.k*cols[t.type][j];}assert(z%L==0);z/=L;if(j==0)assert(z==p-n);if(z<-C[n][j+1]||z>C[p][j+1]){range_reject++;return;}target[j]=I(z);}
    full_search++;small=&cache[p];if(small->empty()){genSmall(0,8,V{});assert((I)small->size()==D[N][p]);sort(small->begin(),small->end(),[](const R&a,const R&b){return a.b[6]<b.b[6];});}
    nodes=skipped=window=tests=hits=0;genLarge(0,N,V{});assert(nodes+skipped==D[N][n]);
    tot_small+=small->size();tot_large+=D[N][n];tot_visited+=nodes;tot_skipped+=skipped;tot_windows+=window;tot_tests+=tests;tot_hits+=hits;
    if(p>=105){vector<R> empty;small->swap(empty);} // bound cache memory for rare large small-side budgets
    if(hits){cerr<<"pattern";for(int a=0;a<k;a++){auto t=terms[ids[a]];cerr<<" "<<t.type<<":"<<t.k;}cerr<<"\n";exit(1);}
}
void summary(){cout<<"patterns "<<patterns<<" range_reject "<<range_reject<<" full_search "<<full_search<<" small "<<tot_small<<" large "<<tot_large<<" visited "<<tot_visited<<" skipped "<<tot_skipped<<" windows "<<tot_windows<<" tests "<<tot_tests<<" hits "<<tot_hits<<endl;}
int main(int argc,char** argv){int types,kinds=argc>1?stoi(argv[1]):5;assert(kinds==3||kinds==4||kinds==5||kinds==6);cin>>N>>L>>types;assert(N==149&&L==1018710&&types==149);ranks.resize(types);residue.resize(types);cols.resize(types);for(int i=0;i<types;i++){cin>>ranks[i]>>residue[i];for(int j=0;j<7;j++)cols[i][j]=readW();assert(cols[i][0]==W(L)*ranks[i]);assert((cols[i][6]%L+L)%L==residue[i]);}
    C[0][0]=1;for(int i=1;i<=N;i++){C[i][0]=1;for(int j=1;j<=7;j++)C[i][j]=C[i-1][j-1]+C[i-1][j];}for(int r=1;r<=N;r++)for(int j=1;j<=7;j++)A[r][j-1]=C[r][j];for(int b=0;b<=N;b++)D[7][b]=1;for(int m=8;m<=N;m++)for(int b=0;b<=N;b++)D[m][b]=D[m-1][b]+(b>=m?D[m][b-m]:0);
    for(int i=0;i<types;i++)for(int k=1;k<=N/ranks[i];k++)for(int s:{-1,1})terms.push_back({i,k*s,((k*s*residue[i])%L+L)%L,s>0?k*ranks[i]:0,s<0?k*ranks[i]:0});
    assert(terms.size()==1118);by.resize(L);vector<Pair> left;I np=0;for(int a=0;a<(int)terms.size();a++){auto A=terms[a];for(int b=a+1;b<(int)terms.size();b++){auto B=terms[b];if(A.type>=B.type||A.p+B.p>N||A.n+B.n>N)continue;Pair P{a,b,A.p+B.p,A.n+B.n};by[(A.z+B.z)%L].push_back(P);np++;if(A.k>0)left.push_back(P);}}
    assert(np==416888);
    if(kinds==6){
        vector<vector<uint64_t>> triples(L);I nt=0;
        auto pack=[](int a,int b,int c,int p,int n){return uint64_t(a)|(uint64_t(b)<<11)|(uint64_t(c)<<22)|(uint64_t(p)<<33)|(uint64_t(n)<<41);};
        auto emit=[&](auto fn){for(int a=0;a<(int)terms.size();a++){auto A=terms[a];for(int b=a+1;b<(int)terms.size();b++){auto B=terms[b];if(A.type>=B.type||A.p+B.p>N||A.n+B.n>N)continue;int z=(A.z+B.z)%L;for(int c=b+1;c<(int)terms.size();c++){auto C=terms[c];int p=A.p+B.p+C.p,n=A.n+B.n+C.n;if(C.type<=B.type||p>N||n>N)continue;fn(a,b,c,p,n,(z+C.z)%L);}}}};
        vector<int> counts(L);emit([&](int a,int b,int c,int p,int n,int z){counts[z]++;nt++;});
        for(int z=0;z<L;z++)triples[z].reserve(counts[z]);
        emit([&](int a,int b,int c,int p,int n,int z){triples[z].push_back(pack(a,b,c,p,n));});
        for(int z=0;z<L;z++)assert(triples[z].size()==counts[z]);
        cerr<<"triple records "<<nt<<endl;
        int start=argc>2?stoi(argv[2]):0,end=argc>3?stoi(argv[3]):(int)left.size();
        assert(0<=start&&start<=end&&end<=(int)left.size());
        cout<<"support 6 left "<<left.size()<<" range "<<start<<" "<<end<<endl;
        for(int i=start;i<end;i++){auto P=left[i];auto A=terms[P.a],B=terms[P.b];int z=(A.z+B.z)%L;
            for(int c=P.b+1;c<(int)terms.size();c++){auto C=terms[c];int pp=P.p+C.p,nn=P.n+C.n;if(C.type<=B.type||pp>N||nn>N)continue;int q=(2*L-z-C.z)%L;
                for(uint64_t u:triples[q]){int a=u&2047;if(terms[a].type<=C.type)continue;int p=(u>>33)&255,n=(u>>41)&255;if(pp+p>N||nn+n>N)continue;int b=(u>>11)&2047,d=(u>>22)&2047;int ids[]={P.a,P.b,c,a,b,d};solve(ids,6,pp+p,nn+n);}
            }
        }
        summary();return 0;
    }
    int start=argc>2?stoi(argv[2]):0,end=argc>3?stoi(argv[3]):(int)left.size();cout<<"support "<<kinds<<" left "<<left.size()<<" range "<<start<<" "<<end<<endl;
    for(int i=start;i<end;i++){
        auto P=left[i];auto A=terms[P.a],B=terms[P.b];int z=(A.z+B.z)%L;
        if(kinds==3){for(int c=P.b+1;c<(int)terms.size();c++){auto C=terms[c];if(C.type<=B.type||P.p+C.p>N||P.n+C.n>N||(z+C.z)%L)continue;int ids[]={P.a,P.b,c};solve(ids,3,P.p+C.p,P.n+C.n);}}
        if(kinds==4){for(auto Q:by[(L-z)%L]){if(terms[Q.a].type<=B.type||P.p+Q.p>N||P.n+Q.n>N)continue;int ids[]={P.a,P.b,Q.a,Q.b};solve(ids,4,P.p+Q.p,P.n+Q.n);}}
        if(kinds==5){for(int c=P.b+1;c<(int)terms.size();c++){auto C=terms[c];if(C.type<=B.type||P.p+C.p>N||P.n+C.n>N)continue;int q=(2*L-z-C.z)%L;for(auto Q:by[q]){if(terms[Q.a].type<=C.type||P.p+C.p+Q.p>N||P.n+C.n+Q.n>N)continue;int ids[]={P.a,P.b,c,Q.a,Q.b};solve(ids,5,P.p+C.p+Q.p,P.n+C.n+Q.n);}}}
    }
    summary();
}
