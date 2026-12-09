#!/usr/bin/env python3
"""Build the exterior-cap extension from the pinned augmented near-forced source.
Usage: python3 golden_switch_exterior_agent10.py old.cpp new.cpp
"""
import sys
p=sys.argv[1];s=open(p).read()
# Preserve original cases and add exact marked clique complement profile.
s=s.replace('vector<int> c;};','vector<int> c;vector<vector<int>> cb;map<vector<int>,int> cp;};',1)
a=s.index(' for(auto a:raw){Case c{');b=s.index('return out;}',a)
s=s[:a]+''' for(auto a:raw){Case c{a[0],a[1],a[2],a[3],a[3]==14?2:1,0,vector<int>(t+1),vector<vector<int>>(t+1,vector<int>(t+1)),{}};vector<int> m(t);int b=0;for(int i=0;i<t;i++)for(int j=i+1;j<t;j++,b++)if(c.code>>b&1){m[i]|=1<<j;m[j]|=1<<i;}int full=(1<<t)-1;vector<int> clique(1<<t),omega(1<<t);for(int z=0;z<=full;z++){bool ok=1;for(int x=z;x;x&=x-1){int i=ct(x);if((z^(1<<i))&~m[i])ok=0;}clique[z]=ok;omega[z]=ok?pc(z):0;for(int x=z;x;x&=x-1)omega[z]=max(omega[z],omega[z^(x&-x)]);}for(int z=0;z<=full;z++)if(clique[z]){c.c[pc(z)]++;c.w=max(c.w,pc(z));c.cb[pc(z)][omega[full^z]]++;}vector<int> perm(t);iota(perm.begin(),perm.end(),0);do{int z=0;vector<int> types;for(int i:perm){z|=1<<i;if(!clique[z])break;types.push_back(omega[full^z]);}c.cp[types]++;}while(next_permutation(perm.begin(),perm.end()));out.push_back(c);}''' + s[b:]
s=s.replace('vector<vector<int>> eligible;','vector<vector<int>> eligible;vector<int> countv,grpMask,rep;vector<vector<vector<int>>> strongEligible;vector<vector<vector<V>>> strongRanks;bool strongBuilt=false;vector<int> fullrows;')
s=s.replace('Oracle(int R,const vector<int>&rows):r(R),t(15-r){','Oracle(int R,const vector<int>&rows):r(R),t(15-r),fullrows(rows){')
point=s.index(' V support(const Case&c,')
s=s[:point]+r'''
 // All max-clique exterior caps and marked-clique residual exterior feasibility.
 void buildStrong(){if(strongBuilt)return;strongBuilt=true;int q=7,full=(1<<(r+q))-1,g=sz.size();grpMask.assign(g,0);vector<int> col(r);for(int i=0;i<q;i++)for(int z=fullrows[i];z;z&=z-1)col[ct(z)]|=1<<i;int gid=0;for(int h=0;h<2;h++){map<int,vector<int>> d;int n=h?q:r;for(int i=0;i<n;i++)d[h?fullrows[i]:col[i]].push_back(i);for(auto&[m,vs]:d){for(int i:vs)grpMask[gid]|=1<<(h?r+i:i);assert(pc(grpMask[gid])==sz[gid]);gid++;}}assert(gid==g);
 countv.resize(N);rep.resize(N);for(int s=1;s<N;s++){int a=s,i=0;while(a%(sz[i]+1)==0){a/=sz[i]+1;i++;}int v=s-stride[i];countv[s]=countv[v]+1;int left=grpMask[i]&~rep[v];assert(left);rep[s]=rep[v]|(left&-left);}
 auto code=[&](int mask){int s=0;for(int i=0;i<g;i++)s+=pc(mask&grpMask[i])*stride[i];return s;};
 vector<int> h(N,0);int W=((1<<r)-1)^127;int switchCount=0;for(int sel=0;sel<128;sel++){int k=W|(127^sel)|(sel<<r);bool valid=true;for(int z=sel;z;z&=z-1)if(fullrows[ct(z)]&(k&((1<<r)-1))){valid=false;break;}if(!valid)continue;assert(pc(k)==r);switchCount++;int l=full^k;for(int x=l;;x=(x-1)&l){int c=code(x);if(st[c].a==pc(x))h[c]=max(h[c],pc(x));if(!x)break;}}
 assert(switchCount>=1);
 // The mixed-radix substate maximum realizes every same-side twin permutation.
 for(int d=0;d<g;d++){int step=stride[d];for(int s=0;s<N;s++)if((s/step)%(sz[d]+1))h[s]=max(h[s],h[s-step]);}
 strongEligible.resize(t+1,vector<vector<int>>(t+1));strongRanks.resize(t+1,vector<vector<V>>(t+1));
 for(int j=1;j<=t;j++){vector<int> lo(N,99),hi(N,-1);for(int s=0;s<N;s++)if(countv[s]==r-j&&st[s].a==countv[s])lo[s]=hi[s]=st[N-1-s].a;
   for(int d=0;d<g;d++){int step=stride[d];for(int s=0;s<N;s++)if((s/step)%(sz[d]+1)){lo[s]=min(lo[s],lo[s-step]);hi[s]=max(hi[s],hi[s-step]);}}
   for(int s:eligible[j])if(h[s]<=q-j&&hi[s]<=q){V v=st[s].v;for(int x=0;x<j;x++)v=xx(v);for(int b=0;b<=t-j;b++)if(lo[s]>=q-b){strongEligible[j][b].push_back(s);strongRanks[j][b].push_back(v);}}
   for(int b=0;b<=t-j;b++){auto&a=strongRanks[j][b];assert(!a.empty());sort(a.begin(),a.end());a.erase(unique(a.begin(),a.end()),a.end());}}
 }
 V strongSupport(const Case&c,const V&w)const{V v=base;for(int j=1;j<=c.w;j++)for(int b=0;b<=t-j;b++)if(c.cb[j][b]){const auto&a=strongRanks[j][b];int ix=0;I low=dot(a[0],w);for(int i=1;i<(int)a.size();i++){I z=dot(a[i],w);if(z<low){low=z;ix=i;}}v=add(v,scale(a[ix],c.cb[j][b]));}return v;}
 pair<V,I> strongChain(const Case&c,const V&w)const{int L=1;for(int i=2;i<=t;i++)L*=i;const I INF=(I(1)<<61);V total=scale(base,L);vector<I> dp(N),next(N);vector<V> vec(N),nv(N);vector<int> arg(N);for(auto&[types,mass]:c.cp){int len=types.size();if(!len)continue;fill(dp.begin(),dp.end(),0);fill(vec.begin(),vec.end(),zero);for(int j=len;j>=1;j--){iota(arg.begin(),arg.end(),0);if(j<len){for(int d=0;d<(int)sz.size();d++){int step=stride[d];for(int s=0;s<N;s++)if((s/step)%(sz[d]+1)>0&&dp[arg[s-step]]<dp[arg[s]])arg[s]=arg[s-step];}}fill(next.begin(),next.end(),INF);for(int s:strongEligible[j][types[j-1]]){int z=arg[s];if(dp[z]==INF)continue;V v=st[s].v;for(int x=0;x<j;x++)v=xx(v);v=add(scale(v,C(t,j)),vec[z]);nv[s]=v;next[s]=dot(v,w);}dp.swap(next);vec.swap(nv);}int k=min_element(dp.begin(),dp.end())-dp.begin();assert(dp[k]!=INF);total=add(total,scale(vec[k],mass));}return {total,L};}
''' + s[point:]
point=s.index('struct Stat{')
s=s[:point]+r'''
Cert strongSeparate(Oracle&o,const Case&c,int ci){o.buildStrong();auto check=[&](V w,bool ch)->I{V v=ch?o.strongChain(c,w).first:o.strongSupport(c,w);return dot(v,w);};for(V w:cached[ci]){I gap=check(w,0);if(gap>0)return {gap,w,3};}for(int kind=3;kind<=4;kind++){D p=tr(o.base);if(dd(p,p)<1e-15)p={1,0,0,0};vector<D> simplex;set<V> seen;for(int it=0;it<64;it++){V w=dir(p);if(kind==4)for(auto&z:w)z/=10;if(w==zero)break;V v=kind==3?o.strongSupport(c,w):o.strongChain(c,w).first;I z=dot(v,w);if(z>0)return {z,w,kind};if(!seen.insert(v).second)break;D a=tr(v);simplex.push_back(a);auto [x,ids]=closest(simplex);vector<D> ss;for(int i:ids)ss.push_back(simplex[i]);simplex.swap(ss);p=x;if(dd(p,p)<1e-12)break;}}return {0,zero,0};}
''' + s[point:]
s=s.replace('rank=0,chain=0,open=0;','rank=0,chain=0,strongrank=0,strongchain=0,open=0;')
s=s.replace('map<vector<int>,Cert>,Hash> graphcache','map<int,Cert>,Hash> graphcache')
s=s.replace('done.find(cs[i].c)','done.find(cs[i].code)')
s=s.replace('c=separate(*oracle,cs[i],i);done[cs[i].c]=c;','c=separate(*oracle,cs[i],i);if(c.gap<=0)c=strongSeparate(*oracle,cs[i],i);done[cs[i].code]=c;')
s=s.replace('if(c.kind==1)s.rank++;else s.chain++;','if(c.kind==1)s.rank++;else if(c.kind==2)s.chain++;else if(c.kind==3)s.strongrank++;else s.strongchain++;')
s=s.replace('s.rank+s.chain+s.open','s.rank+s.chain+s.strongrank+s.strongchain+s.open')
s=s.replace('b.chain+=s.chain;b.open+=s.open;','b.chain+=s.chain;b.strongrank+=s.strongrank;b.strongchain+=s.strongchain;b.open+=s.open;')
s=s.replace('<<s.chain<<" "<<s.open','<<s.chain<<" "<<s.strongrank<<" "<<s.strongchain<<" "<<s.open')
s=s.replace('int main(int argc,char**argv){assert(argc>=3);','int main(int argc,char**argv){assert(argc>=3);if(string(argv[1])=="matrix"){assert(argc==11);int r=atoi(argv[2]),code=atoi(argv[3]);vector<int> rows;for(int i=4;i<11;i++)rows.push_back(atoi(argv[i]));auto cs=cases(r);for(int i=0;i<(int)cs.size();i++)if(cs[i].code==code){Oracle o(r,rows);auto a=separate(o,cs[i],i);auto b=strongSeparate(o,cs[i],i);cout<<"MATRIX old "<<a.kind<<" "<<a.gap<<" strong "<<b.kind<<" "<<b.gap<<"\\n";return 0;}assert(false);} ')
open(sys.argv[2],'w').write(s)
