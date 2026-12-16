#!/usr/bin/env python3
import pathlib,sys
assert len(sys.argv)==3
s=pathlib.Path(sys.argv[1]).read_text()
old='if(base+sepmax(U,R)+2*(Z)err<0){cnt.quad++;return true;}return false;}'
new='if(base+sepmax(U,R)+2*(Z)err<0){cnt.quad++;return true;}\n // Preserve disjoint pair cross terms, choosing high interaction magnitude times widths.\n int used=0;vector<pair<int,int>> pairs;while(true){int ii=-1,jj=-1;Z score=0;for(int i=0;i<B;i++)if(!(used>>i&1)&&R.hi[i]>R.lo[i])for(int j=i+1;j<B;j++)if(!(used>>j&1)&&R.hi[j]>R.lo[j]){Z c=H[i][j]-shift[i]-shift[j];Z z=(c<0?-c:c)*(R.hi[i]-R.lo[i])*(R.hi[j]-R.lo[j]);if(z>score){score=z;ii=i;jj=j;}}if(ii<0)break;used|=(1<<ii)|(1<<jj);pairs.push_back({ii,jj});}\n if(pairs.empty())return false;\n Z dp[56],nd[56];fill(dp,dp+56,-INF);dp[0]=0;int ls=0,hs=0;\n auto append=[&](Z*v,int l,int h){fill(nd,nd+56,-INF);for(int x=l;x<=h;x++)for(int s=ls;s<=min(hs,S-x);s++)nd[s+x]=max(nd[s+x],dp[s]+v[x]);ls+=l;hs=min(S,hs+h);copy(nd,nd+56,dp);};\n for(auto [i,j]:pairs){Z a=H[i][j]-shift[i]-shift[j],v[24];fill(v,v+24,-INF);for(int x=R.lo[i];x<=R.hi[i];x++)for(int y=R.lo[j];y<=R.hi[j];y++){Z dx=x-x0[i],dy=y-x0[j],q=a>=0?dx-dy:dx+dy;v[x+y]=max(v[x+y],U[i][x]+U[j][y]-(a>=0?a:-a)*q*q);}append(v,R.lo[i]+R.lo[j],R.hi[i]+R.hi[j]);}\n for(int i=0;i<B;i++)if(!(used>>i&1))append(U[i],R.lo[i],R.hi[i]);if(base+dp[S]+2*(Z)err<0){cnt.quad++;return true;}return false;}'
assert s.count(old)==1
assert s.count('#include "sample37.hpp"')==1
s=s.replace(old,new).replace('#include "sample37.hpp"','#include "sample37-rational.hpp"')
pathlib.Path(sys.argv[2]).write_text(s)
