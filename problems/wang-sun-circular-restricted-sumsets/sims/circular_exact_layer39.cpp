// Exact coefficient-layer exploration for the still-open saturated odd-cycle
// bound. At excess E=p,p+1,p+2, reduce exactly three exponent units to get
// sum-polynomial degree E-3<p. A nonzero trace suffices by A62's formula.
// For existence of such a coefficient, adjacent unmodified M(1)^2=I pairs
// may be removed; a successful reduction on the compressed odd profile
// lifts to the longer one. Enumerate profiles with at most one gap of 1
// between positive-excess entries. This is a finite profile exploration
// for the listed primes, not an all-prime proof.
#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <vector>
using namespace std;
struct M{int a,b,c,d;};
int mod(int a,int p){a%=p;return a<0?a+p:a;}
M mul(M x,M y,int p){return{mod(x.a*y.a+x.b*y.c,p),mod(x.a*y.b+x.b*y.d,p),mod(x.c*y.a+x.d*y.c,p),mod(x.c*y.b+x.d*y.d,p)};}
M mat(int d,int p){return{mod(d,p),p-1,mod(d*(d-1),p),mod(-d,p)};}
bool canon(const vector<int>&d){
    int n=d.size();
    for(int r=0;r<n;r++){
        for(int rev=0;rev<2;rev++){
            for(int i=0;i<n;i++){
                int x=d[(r+(rev?-i:i)+n)%n];
                if(x<d[i])return false;
                if(x>d[i])break;
            }
        }
    }
    return true;
}
bool trace_nonzero(const vector<int>&d,int p){
    M m={1,0,0,1};
    for(int x:d)m=mul(m,mat(x,p),p);
    return mod(m.a+m.d,p)!=0;
}
bool some_reduction(vector<int>&d,int p,int i,int rem){
    if(!rem)return trace_nonzero(d,p);
    int n=d.size();
    if(i==n)return false;
    for(int j=min(rem,d[i]);j>=0;j--){
        d[i]-=j;bool ok=some_reduction(d,p,i+1,rem-j);d[i]+=j;
        if(ok)return true;
    }
    return false;
}
struct Search{
    int p,E;
    uint64_t profiles=0,bad=0;
    vector<int>parts;
    Search(int p,int E):p(p),E(E){}
    void emit(){
        int m=parts.size(); if(m>25)return;
        // Every compressed cyclic profile has a positive-excess first entry.
        for(int mask=0;mask<(1<<m);mask++){
            int n=m+__builtin_popcount((unsigned)mask);
            if(n<3||!(n&1))continue;
            vector<int>d;
            // Canonicalize over rotations beginning with the *maximum*
            // value: ordinary lexicographic min could start on a gap of 1.
            for(int i=0;i<m;i++){d.push_back(parts[i]+1);if(mask&(1<<i))d.push_back(1);}
            vector<int> canonical=d;
            for(int r=0;r<n;r++)for(int rev=0;rev<2;rev++){
                vector<int>x(n);for(int i=0;i<n;i++)x[i]=d[(r+(rev?-i:i)+n)%n];
                canonical=max(canonical,x);
            }
            if(d!=canonical)continue;
            profiles++;
            if(!some_reduction(d,p,0,3)){
                bad++;
                if(bad<=20){cout<<"BAD p="<<p<<" E="<<E<<" d";for(int x:d)cout<<" "<<x;cout<<"\n";}
            }
        }
    }
    void comp(int left){
        if(!left){emit();return;}
        for(int x=1;x<=min(left,p-2);x++){parts.push_back(x);comp(left-x);parts.pop_back();}
    }
    void run(){comp(E);cout<<"TOTAL p="<<p<<" E="<<E<<" profiles="<<profiles<<" bad="<<bad<<"\n";}
};
int main(){
    for(int p:{3,5,7,11,13})
        for(int E:{p,p+1,p+2})Search(p,E).run();
}
