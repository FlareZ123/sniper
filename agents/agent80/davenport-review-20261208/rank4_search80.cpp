// Independent exact CSP for the compressed rank-four type B obstruction.
// No ternary stabilizer or rank-three census is used.  C++17, GNU __int128.
#include <array>
#include <algorithm>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <vector>
using namespace std;
using Mask=unsigned __int128;
constexpr Mask bit(int x){return Mask(1)<<x;}
constexpr Mask NONZERO=(bit(81)-1)^1;
using Row=array<int,4>;
using Dom=array<Mask,4>;
int add[81][81],inv[81];
int sum(const Row& r){return add[add[r[0]][r[1]]][add[r[2]][r[3]]];}
int diff(int x,int y){return add[x][inv[y]];}
int pull(Mask& m){uint64_t lo=(uint64_t)m;int x=lo?__builtin_ctzll(lo):64+__builtin_ctzll((uint64_t)(m>>64));m&=m-1;return x;}
Mask G[81][81],C[81][81],Fshift[81],above[81];
bool F[81];
vector<int> words;
Row A,B,D;
int target,vv,asum,bsum;
long long firstRows,secondRows,completeRows,solutions,splitTests;
Mask firstPair[4][81],bothPair[4][81];
void initialize(int v){
    int powers[4]={1,3,9,27};
    for(int x=0;x<81;x++)for(int y=0;y<81;y++){
        int s=0;for(int p:powers)s+=((x/p+y/p)%3)*p;add[x][y]=s;if(!s)inv[x]=y;
    }
    for(int x=0;x<81;x++)above[x]=NONZERO&~(bit(x)-1);
    array<int,5> pairs{1,3,9,27,v};
    int q[81]={};int total=0;for(int a:pairs)total=add[total][a];target=inv[total];
    fill(F,F+81,true);
    for(int s=0;s<32;s++){
        int x=0;for(int i=0;i<5;i++)if((s>>i)&1)x=add[x][pairs[i]];
        q[x]+=__builtin_popcount((unsigned)s)%2?-1:1;F[inv[x]]=false;
    }
    assert(q[0]%3==1 && ((q[total]%3)+3)%3==2);
    for(int x=0;x<81;x++){
        Fshift[x]=0;for(int y=0;y<81;y++)if(F[add[x][y]])Fshift[x]|=bit(y);
    }
    for(int x=0;x<81;x++)for(int y=0;y<81;y++){
        G[x][y]=0;
        for(int z=1;z<81;z++){
            // Negative of the triple squarefree coefficient in q(-t.x).
            int val=q[0]-q[inv[x]]-q[inv[y]]-q[inv[z]]+q[inv[add[x][y]]]+q[inv[add[x][z]]]+q[inv[add[y][z]]]-q[inv[add[add[x][y]][z]]];
            if((val%3+3)%3==1)G[x][y]|=bit(z);
        }
        C[x][y]=G[x][y]&Fshift[add[x][y]];
    }
    words.clear();for(int s=1;s<4095;s++){
        int g=0;for(int i=0;i<12;i++)if(s>>i&1)g^=i+4;
        if(!g)words.push_back(s);
    }
    assert(words.size()==254);
}
bool rowTriples(const Row&r){
    return (G[r[0]][r[1]]&bit(r[2]))&&(G[r[0]][r[1]]&bit(r[3]))&&(G[r[0]][r[2]]&bit(r[3]))&&(G[r[1]][r[2]]&bit(r[3]));
}
void prepareFirst(){
    for(int d=1;d<4;d++)for(int x=0;x<81;x++){
        Mask m=NONZERO;
        for(int i=0;i<4;i++)if(i<(i^d))m&=Fshift[add[add[A[i]][A[i^d]]][x]];
        firstPair[d][x]=m;
    }
}
void prepareBoth(){
    for(int d=1;d<4;d++)for(int x=0;x<81;x++){
        Mask m=firstPair[d][x];
        for(int i=0;i<4;i++)if(i<(i^d))m&=Fshift[add[add[B[i]][B[i^d]]][x]];
        bothPair[d][x]=m;
    }
}
// All possible binary-zero subset sums, computed independently as a 1296-bit
// reachability array. Check every pair split; no reliance on a frozen survivor list.
void checkSplits(){
    array<int,5> pairs{1,3,9,27,vv};
    vector<pair<int,int>> seq;
    for(int a:pairs)seq.emplace_back(0,a);
    for(int i=0;i<4;i++){seq.emplace_back(4+i,A[i]);seq.emplace_back(8+i,B[i]);seq.emplace_back(12+i,D[i]);}
    for(int removed=0;removed<5;removed++){
        array<bool,1296> R{};R[0]=true;
        for(int i=0;i<(int)seq.size();i++)if(i!=removed){
            auto old=R;auto [g,x]=seq[i];
            for(int j=0;j<1296;j++)if(old[j])R[(j/81^g)*81+add[j%81][x]]=true;
        }
        for(int g=4;g<16;g++)for(int x=0;x<81;x++){
            ++splitTests;int y=diff(pairs[removed],x);
            if(!R[g*81+inv[x]]&&!R[g*81+inv[y]]){
                cerr<<"SPLIT SURVIVOR v="<<vv<<" pair="<<removed<<" g="<<g<<" x="<<x<<endl;abort();
            }
        }
    }
}
void finish(){
    ++completeRows;
    int y[12];for(int i=0;i<4;i++){y[i]=A[i];y[i+4]=B[i];y[i+8]=D[i];}
    for(int s:words){int t=0;for(int i=0;i<12;i++)if(s>>i&1)t=add[t][y[i]];if(!F[t])return;}
    ++solutions;
    cout<<"survivor "<<vv;for(int x:y)cout<<' '<<x;cout<<'\n';
    checkSplits();
}
void searchD(Dom dom){
    // Row relabelling allows the sorted first row to be lexicographically
    // least of the three. This is our only extra symmetry beyond A sorting
    // and B translation; no ternary automorphisms are quotiented out.
    int dsum=diff(target,add[asum][bsum]);if(!F[dsum])return;
    prepareBoth();
    // No row-3 variable is skipped: the last is forced by total sum.
    Mask m0=dom[0];while(m0){D[0]=pull(m0);
        Mask m1=dom[1]&bothPair[1][D[0]];while(m1){D[1]=pull(m1);
            Mask m2=dom[2]&bothPair[2][D[0]]&bothPair[3][D[1]]&G[D[0]][D[1]];while(m2){D[2]=pull(m2);
                D[3]=diff(dsum,add[add[D[0]][D[1]]][D[2]]);
                if(!(dom[3]&bothPair[3][D[0]]&bothPair[2][D[1]]&bothPair[1][D[2]]&bit(D[3])))continue;
                if(!rowTriples(D))continue;
                Row ds=D;sort(ds.begin(),ds.end());if(ds<A)continue;
                finish();
            }
        }
    }
}
// Assign row B one entry at a time; each assignment immediately restricts all
// four D domains by cross-row triples. This differs from the original replay.
void searchB(int j,Dom d){
    if(j==4){
        bsum=sum(B);if(!F[bsum]||!F[add[asum][bsum]])return;
        Row bs=B;sort(bs.begin(),bs.end());if(bs<A)return;
        ++secondRows;searchD(d);return;
    }
    Mask m=j?above[B[0]]:NONZERO;
    if(j==0)m&=above[A[0]]; // B sorted multiset cannot begin smaller than A.
    for(int i=0;i<j;i++)m&=firstPair[i^j][B[i]];
    for(int i=0;i<j;i++)for(int k=i+1;k<j;k++)m&=G[B[i]][B[k]];
    while(m){B[j]=pull(m);Dom e;bool ok=true;
        for(int k=0;k<4;k++){e[k]=d[k]&C[A[j^k]][B[j]];if(!e[k]){ok=false;break;}}
        if(ok)searchB(j+1,e);
    }
}
void run(int v){
    vv=v;initialize(v);firstRows=secondRows=completeRows=solutions=splitTests=0;
    // Sort A; choose A among rows with lexicographically least sorted multiset.
    for(A[0]=1;A[0]<81;A[0]++)for(A[1]=A[0];A[1]<81;A[1]++){
        Mask m2=G[A[0]][A[1]]&above[A[1]];while(m2){A[2]=pull(m2);
            Mask m3=G[A[0]][A[1]]&G[A[0]][A[2]]&G[A[1]][A[2]]&above[A[2]];while(m3){A[3]=pull(m3);
                asum=sum(A);if(!F[asum])continue;
                ++firstRows;prepareFirst();Dom d;d.fill(above[A[0]]);searchB(0,d);
            }
        }
    }
    cout<<"v="<<v<<" first="<<firstRows<<" second="<<secondRows<<" complete="<<completeRows<<" survivors="<<solutions<<" splits="<<splitTests<<endl;
}
int main(int argc,char**argv){
    if(argc>1){run(atoi(argv[1]));return 0;}
    for(int ones=1;ones<=4;ones++)for(int twos=0;twos<=4-ones;twos++){
        int v=0,p=1;for(int i=0;i<ones+twos;i++,p*=3)v+=(i<ones?1:2)*p;run(v);
    }
}
