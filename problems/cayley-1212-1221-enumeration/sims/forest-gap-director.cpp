// Exact maximal-span signature DP for the 1221 free-run leading numerator.
// Compile: g++ -O3 -std=c++17 forest_gap.cpp -o forest_gap
// Run: ./forest_gap 10. Counts checked for unsigned 64-bit overflow.
#include <algorithm>
#include <cassert>
#include <chrono>
#include <cstdint>
#include <cstdlib>
#include <iostream>
#include <limits>
#include <stdexcept>
#include <string>
#include <unordered_map>
#include <vector>
using namespace std;
using U = uint64_t;
using Poly = vector<U>;
using Map = unordered_map<string,Poly>;
static U addmul(U a,U b,U c) {
    if (b && c > (numeric_limits<U>::max()-a)/b) throw overflow_error("count overflow");
    return a+b*c;
}
struct Span {int f=-1,l=-1,first=-1,last=-1,private_n=0;};
static void advance_state(const string &s,const Poly &p,Map &out) {
    int L=s.size();
    // Use ordered, nonnesting maximal intervals. + opens; - closes oldest; o is any other event.
    vector<Span> spans;
    vector<int> event_id(L,-1);
    vector<U> active(L+1);
    U mask=0;int closed=0;
    for(int h=0;h<L;h++) {
        char c=s[h];
        if(c=='+') {if(spans.size()>=64)throw overflow_error("too many spans");event_id[h]=spans.size();Span a;a.f=h+1;spans.push_back(a);mask|=U(1)<<event_id[h];}
        else if(c=='-') {event_id[h]=closed;spans[closed].l=h+1;mask&=~(U(1)<<closed++);}
        active[h+1]=mask;
    }
    assert(!mask && closed==(int)spans.size());
    for(int h=0;h<=L;h++) if(active[h] && !(active[h]&(active[h]-1))) {
        auto &a=spans[__builtin_ctzll(active[h])];
        if(a.first<0)a.first=h;
        a.last=h;++a.private_n;
    }
    for(auto &a:spans)assert(a.private_n);
    vector<unsigned char> mark(L+1);
    for(int i=0;i<=L;i++) for(int j=i;j<=L;j++) {
        if(active[i]&active[j])continue; // k may not lie inside any old maximal span.
        U swallowed=0,w=1;bool ok=true;
        fill(mark.begin(),mark.end(),0);
        for(int a=0;a<(int)spans.size();a++) {
            auto &x=spans[a];
            if(i<x.f && x.l<=j) {
                swallowed|=U(1)<<a;
                w=addmul(0,w,x.private_n);
                mark[x.first]=1; // all private choices yield the same new signature.
            } else if(x.first>i && x.last<j) {ok=false;break;}
        }
        if(!ok)continue;
        if(!swallowed) {
            // New maximum needs a private gap; endpoints sharing a vacant gap are allowed.
            bool vacant=false;
            for(int h=i;h<=j;h++)if(!active[h]){vacant=true;break;}
            if(!vacant)continue;
        }
        string next;next.reserve(L+2+__builtin_popcountll(swallowed));
        for(int h=0;h<=L;h++) {
            if(h==i)next+='+';
            if(mark[h])next+='o';
            if(h==j)next+='-';
            if(h<L)next+=(event_id[h]>=0 && (swallowed&(U(1)<<event_id[h])))?'o':s[h];
        }
#ifndef NDEBUG
        // Independent scan of the new endpoint signature for proper order and private gaps.
        int a=0,b=0;U m=0,private_seen=0;
        for(char c:next){if(c=='+')m|=U(1)<<a++;else if(c=='-'){assert(m&(U(1)<<b));m&=~(U(1)<<b++);}if(m&&!(m&(m-1)))private_seen|=m;assert(__builtin_popcountll(m)<=2);}
        assert(!m&&a==b&&__builtin_popcountll(private_seen)==a);
#endif
        int d=(active[i]!=0)+(active[j]!=0);
        auto &q=out[next];if(q.size()<p.size()+d)q.resize(p.size()+d);
        for(size_t h=0;h<p.size();h++)q[h+d]=addmul(q[h+d],w,p[h]);
    }
}
int main(int argc,char **argv){
    int K=argc>1?atoi(argv[1]):9;
    if(K<1||K>12)throw invalid_argument("choose 1<=K<=12; checked uint64 counts");
    Map states;states[""]={1};
    for(int k=1;k<=K;k++){
        Map next;next.reserve(states.size()*5);
        for(auto &kv:states)advance_state(kv.first,kv.second,next);
        states.swap(next);
        string target="+"+string(3*k-3,'o')+"-";
        auto &p=states.at(target);U total=0;
        for(U c:p)total=addmul(total,1,c);
        cout<<k<<" states="<<states.size()<<" total="<<total<<" coeffs=";
        for(U c:p)cout<<c<<",";cout<<endl;
    }
}
