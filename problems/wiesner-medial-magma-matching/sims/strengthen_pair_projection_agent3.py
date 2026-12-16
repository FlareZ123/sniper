#!/usr/bin/env python3
"""Strengthen the C9/C8 physical-row projector by exact interval-mass pair
overlap and, with --edges, necessary literal proper-edge rank compatibility.
Read the generated C++ on stdin, write the transformed C++ on stdout.
"""
import sys
s=sys.stdin.read()
def sub(a,b):
    global s
    assert s.count(a)==1,a
    s=s.replace(a,b)
a=s.index(" bool compatible(const U&lo,int depth){")
b=s.index(" void dfs(",a)
s=s[:a]+""" // Exact minimum pair overlap in the independent projected interval boxes,
 // with both full row masses constrained to 19. The boxes relax the true ranks.
 bool pairPossible(const Cand&a,const Cand&b){
  int base=0,al=0,bl=0,au=0,bu=0,freeA=0,freeB=0,maxU=0;
  int xL=0,xU=0,yL=0,yU=0;U da{},dXL{},dXU{},dYL{},dYU{};
  for(int z=0;z<Z;z++){
   int l=a.lower[z],m=b.lower[z],h=a.upper[z],k=b.upper[z];
   base+=min(l,m);al+=l;bl+=m;au+=h;bu+=k;
   freeA+=max(0,h-max(l,m));freeB+=max(0,k-max(l,m));maxU+=max(h,k);
   da[z]=abs(l-m);
   if(l<=m){xL+=l;xU+=h;dXL[z]=-l;dXU[z]=-h;dYL[z]=m;dYU[z]=k;}
   else{yL+=m;yU+=k;dXL[z]=l;dXU[z]=h;dYL[z]=-m;dYU[z]=-k;}
  }
  if(base>9||38-maxU>9||base+max({0,19-al-freeA,19-bl-freeB})>9)return false;
  // For a subset S, min_x x(S)=max(lower_x(S),19-upper_x(S^c)).
  // Start with the coordinatewise-minimum lower-bound partition; flipping
  // coordinates adds nonnegative abs(lowerA-lowerB) to its baseline cost.
  auto go=[&](auto&&self,int first,int cost,int lx,int ux,int ly,int uy)->bool{
   if(max(lx,19-au+ux)+max(ly,19-bu+uy)<=9)return true;
   for(int z=first;z<Z;z++)if(cost+da[z]<=9&&self(self,z+1,cost+da[z],lx+dXL[z],ux+dXU[z],ly+dYL[z],uy+dYU[z]))return true;
   return false;
  };return go(go,0,base,xL,xU,yL,yU);
 }
 bool compatible(const Cand&a,int depth){
  for(int x=0;x<depth;x++)if(!pairPossible(a,opts[order[x]][chosen[x]])){pairfails++;return false;}
  return true;
 }
""" +s[b:]
sub("!compatible(a.lower,depth)","!compatible(a,depth)")
sub("int v=0;for(int z=0;z<Z;z++)v+=min(x.lower[z],y.lower[z]);if(v<=9){ok=true;break;}","if(pairPossible(x,y)){ok=true;break;}")
if "--edges" in sys.argv:
    changes=[
    ("int lo[Z][N]{},hi[Z][N]{};int fixed[Z]{};","int lo[Z][N]{},hi[Z][N]{},must[Z][N]{},may[Z][N]{};int fixed[Z]{};"),
    ("array<int,N> lo{},hi{};int fixed=0,cost=0;","array<int,N> lo{},hi{},must{},may{};int fixed=0,cost=0;"),
    ("if(w<0){g.lo[r]++;g.lo[t]++;}if(w<=0){g.hi[r]++;g.hi[t]++;}","if(w<0){g.lo[r]++;g.lo[t]++;g.must[r]|=1<<t;g.must[t]|=1<<r;}if(w<=0){g.hi[r]++;g.hi[t]++;g.may[r]|=1<<t;g.may[t]|=1<<r;}"),
    ("g.hi[r]+=d;g.hi[t]+=d;};","g.hi[r]+=d;g.hi[t]+=d;g.must[r]^=1<<t;g.must[t]^=1<<r;g.may[r]^=1<<t;g.may[t]^=1<<r;};"),
    ("U lower,upper;U ranks;","U lower,upper;U ranks,may{},must{};"),
    ("if(!c.ranks[z]){ok=false;break;}}","if(!c.ranks[z]){ok=false;break;}c.must[z]=(1<<N)-1;for(int m=c.ranks[z];m;m&=m-1){int r=__builtin_ctz((unsigned)m);c.may[z]|=g.may[z][r];c.must[z]&=g.must[z][r]|(1<<r);}}"),
    ("bool pairPossible(const Cand&a,const Cand&b){","bool pairPossible(const Cand&a,const Cand&b){\n  int possible=0,forced=0;for(int z=0;z<Z;z++){if(a.ranks[z]==b.ranks[z]&&pc(a.ranks[z])==1)return false;if(a.may[z]&b.ranks[z])possible|=1<<z;if(!(b.ranks[z]&~a.must[z]))forced|=1<<z;}if(!possible||pc(forced)>1)return false;"),
    ("copy(a.graph.hi.begin(),a.graph.hi.end(),gg.hi[z]);if(z==rc)","copy(a.graph.hi.begin(),a.graph.hi.end(),gg.hi[z]);copy(a.graph.must.begin(),a.graph.must.end(),gg.must[z]);copy(a.graph.may.begin(),a.graph.may.end(),gg.may[z]);if(z==rc)"),
    ]
    for a,b in changes: sub(a,b)
sys.stdout.write(s)
